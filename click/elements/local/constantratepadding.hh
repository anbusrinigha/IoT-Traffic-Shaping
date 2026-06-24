#ifndef CLICK_CONSTANTRATEPADDING_HH
#define CLICK_CONSTANTRATEPADDING_HH

#include <click/element.hh>
#include <click/timer.hh>
#include <click/packet.hh>
#include <deque>

CLICK_DECLS

class ConstantRatePadding : public Element {
public:
    ConstantRatePadding() CLICK_COLD;
    ~ConstantRatePadding() CLICK_COLD;

    const char *class_name() const { return "ConstantRatePadding"; }
    const char *port_count() const { return "1/1"; }
    const char *processing() const { return PUSH; }

    int configure(Vector<String> &, ErrorHandler *) CLICK_COLD;
    int initialize(ErrorHandler *) CLICK_COLD;
    void push(int, Packet *);
    void run_timer(Timer *);

private:
    Timer _timer;
    std::deque<Packet *> _queue;

    unsigned _interval_us;
    unsigned _packet_size;
    unsigned _max_queue;

    uint64_t _real_received;
    uint64_t _real_sent;
    uint64_t _dummy_sent;
    uint64_t _dropped;

    WritablePacket *make_dummy_packet();
    Packet *pad_packet(Packet *);
};

CLICK_ENDDECLS

#endif
