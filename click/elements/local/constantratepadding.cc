#include <click/config.h>
#include "constantratepadding.hh"
#include <click/args.hh>
#include <click/error.hh>
#include <click/glue.hh>
#include <cstring>

CLICK_DECLS

ConstantRatePadding::ConstantRatePadding()
    : _timer(this),
      _interval_us(100000),
      _packet_size(500),
      _max_queue(1000),
      _real_received(0),
      _real_sent(0),
      _dummy_sent(0),
      _dropped(0)
{
}

ConstantRatePadding::~ConstantRatePadding()
{
    while (!_queue.empty()) {
        _queue.front()->kill();
        _queue.pop_front();
    }
}

int
ConstantRatePadding::configure(Vector<String> &conf, ErrorHandler *errh)
{
    return Args(conf, this, errh)
        .read_or_set("INTERVAL", _interval_us, 100000)
        .read_or_set("SIZE", _packet_size, 500)
        .read_or_set("MAX_QUEUE", _max_queue, 1000)
        .complete();
}

int
ConstantRatePadding::initialize(ErrorHandler *)
{
    _timer.initialize(this);
    _timer.schedule_after_usec(_interval_us);

    click_chatter("ConstantRatePadding initialized: INTERVAL=%u us SIZE=%u MAX_QUEUE=%u",
                  _interval_us, _packet_size, _max_queue);
    return 0;
}

void
ConstantRatePadding::push(int, Packet *p)
{
    _real_received++;

    if (_queue.size() >= _max_queue) {
        p->kill();
        _dropped++;
        return;
    }

    _queue.push_back(p);
}

Packet *
ConstantRatePadding::pad_packet(Packet *p)
{
    if (p->length() >= _packet_size)
        return p;

    WritablePacket *q = p->uniqueify();
    if (!q)
        return p;

    unsigned pad_len = _packet_size - q->length();
    unsigned char *pad = q->put(pad_len);

    if (pad)
        memset(pad, 0, pad_len);

    return q;
}

WritablePacket *
ConstantRatePadding::make_dummy_packet()
{
    WritablePacket *q = Packet::make(_packet_size);
    if (!q)
        return 0;

    memset(q->data(), 0, _packet_size);

    unsigned char *d = q->data();

    for (int i = 0; i < 6; i++)
        d[i] = 0xff;

    for (int i = 6; i < 12; i++)
        d[i] = 0x00;

    d[12] = 0x88;
    d[13] = 0xB5;

    return q;
}

void
ConstantRatePadding::run_timer(Timer *)
{
    Packet *out = 0;

    if (!_queue.empty()) {
        out = _queue.front();
        _queue.pop_front();
        out = pad_packet(out);
        _real_sent++;
    } else {
        out = make_dummy_packet();
        _dummy_sent++;
    }

    if (out)
        output(0).push(out);

    _timer.schedule_after_usec(_interval_us);
}

CLICK_ENDDECLS
EXPORT_ELEMENT(ConstantRatePadding)
ELEMENT_MT_SAFE(ConstantRatePadding)
