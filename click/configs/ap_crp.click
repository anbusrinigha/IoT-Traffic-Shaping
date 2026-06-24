FromDevice(wlp3s0)
  -> Print("CRP_IN", MAXLENGTH 80)
  -> ConstantRatePadding(INTERVAL 100000, SIZE 500, MAX_QUEUE 1000)
  -> Queue
  -> ToDevice(enp4s0);
