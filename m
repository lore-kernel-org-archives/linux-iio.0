Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973291;
	b=co8DrDjwHsFrywDXXzQdqBTnt8o943Mla009DAsVURBPHVmarkFN9zbxDm/CbJ+d3EWH
	 qLSMIy+brpND1MAYqcAmEW0ZbFC4yRvEUB4HxsDOB9z5MHgR0NEF1YAhTS5snRoSWgK6k
	 xb3g9HXED0E5ICTFlEWqoMgB3iNlHnqk0rhRft74tKrtCNwc/b0Dr8RlfNHB0DlxDqTCm
	 5IC+OOfX2V0Nw6EUKb1yUU7IMXfL/bd6dwSEpLqJTPOj2L8OwVr424DdJjMQloqEfEEiT
	 u+OMOXTCor6cx1IGOwcDy6tGiS00pwlarObjEyRs/OAK8YW571cd3DHv8S4JHy0zNrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gbWR7jXNQ4d3GYAQCKGIUrnPg3pxHdoA+z5TD1Bg/GA=;
	b=pAs0nkeHXlqiHeR4OmadrtIRlQpTuIHXCIk7AaeHyVkAYK/wy76SqLKN7NCsO0OsP+m4
	 bryMhGZAkRgkbwU7f246/bSUZcZAaXzgqCmgZIdOZEfhWD6qqNjrugJ0eERQnzQ+VJ4Yx
	 zNoU63RQYmnsk0ewbcA2uL7++OtaJrZ7b/FR/cnHKd1srmp5SD3TeLhDtUh2j4IYNFDsF
	 Nd9pjyzhW2egsNk7pVWvRiLyPEFK930ivjhU5EPlL9z/1fNO3PvQiwFovpT4w2OUwIDdy
	 Lt2Wel6TivM1xz5k5+1cYqg7ijuIxaOJI/rZN+rTBjxZfy1es2IZtwahTxDE1hDy/Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JkmGXBYE;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4F6606A323
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 17:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB4F6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JkmGXBYE
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495d543b91so582746985a.0
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 09:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795973284; x=1796578084; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbWR7jXNQ4d3GYAQCKGIUrnPg3pxHdoA+z5TD1Bg/GA=;
        b=JkmGXBYE16TyD6KOzJ/ycXbePGcEpFGD1k8/fglSPU6pqoS3ETvtQ7wsIFEXwLMDqL
         /1VbtFl45+nhsjoEIlMjMVbCwX1NAXBQdTF82bamtPuksqTbl4QbGG82ZeFR3u+tXe/J
         gvaO1rEQIuj/vnK8v4iaB4k/T/nv96FDUEGDkAcDrWVfkqog2hlfC7/HejTSmPGS9SxO
         BF3h7Jg9QUFLgza3AKLe/M6pQ79noXEqRoj1rsAqsKi9WcIDGgSVU4NcBzFL0AwLMAKV
         gk0Au7HV1e7WDeuDzpWh+GfJN5chLvFkEQqTP0hMKChCuojzbUO8JAkAVps5o4j0JrN8
         9hSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795973284; x=1796578084;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbWR7jXNQ4d3GYAQCKGIUrnPg3pxHdoA+z5TD1Bg/GA=;
        b=Qs4EWOkAbbPHNBygNCYOhB8VAzwO6loAGwLBslkF6Pdznr1CzrNX8LQu5SyIsuxhUK
         NMlEX6VSd/GVsHZ3/4IXdDWoyB9kV4x50ieL/DvEPUY71CYW2t17XbBFWXH65efwmBSv
         xDR0mapWWIee4M8ttxj30IP9lIrDJJOOFxjxIoXvzeUu5ont7FdRAW/ZjgH+RnwvLJ/n
         E84aWS3gy0AdXl8pHsF1LL0RMuzQmE3c0uQS33fApyLzqZndNOZQ9jyzwOAgDoz+XbHd
         4K1rz4acTIMMUjP2eLRjmBOZ3i2YZgG+VzZWW96pq4Ys3ZlVxr+DdKq4cTnn9xLS8rMZ
         jnkQ==
X-Gm-Message-State: APuU4Z95QSJjlpsxpw57GWs857UcqATWP7xIJszMVEaQr0Pok5KyTEfi
	vFVlr8UF4tNdc62VidFsrnGlc+KCbFpoekqMXeGj6NCVAuI7BX/2QHYpjVavv1+5oO4=
X-Gm-Gg: AZFdTZcZOxjZ819IFv43Apn5/VDCpWS8YDY6bKSM91NXbk1t4hqWW4suvwKl3v9fNOd
	PoefJj+AuqtctLDs39xvBLeuz2dOZxokQU5Xn/0T32URQCRetpQXnTtS8mnXbdgNGy9DWTsIMzl
	nWjgUm78vz3OAGerzmXkLxKzKJFBOVflpB/+FMgGhHOp/9mg3tu7N7MJkr1+sxcJvpyi3aQPEsf
	i/CMnE2X8AaBv/UnhyccWoh+a0U7ol7Lgp1kAbEmGQAQIFyD6/Hkt/Oh8zjvoQy4IMl1TnnHVyw
	oWaVvanAkeB8CGi+Qfw3kXIM5+wHizxH3Evbvpj6yomCfv1j/TIVSjNleiPFDXdkMx7BKthAHwX
	ZsOHGWxYTPIcNbM0mgvtFKAlvht+tqcmhdk6rzQtrTMoYMKHBEanGwPBRaNEHqjCh7s552RTTCK
	cZKCfNuhUmi0hImijRkXHJhuqn8xUxAYlYFuwodmhNPn5GrHxqx01BWE7mBvv3WE7DQOetd2I4/
	5nHvuDaUi11qe4cS3CXoFLXwDs8EWTFOAXegkpK+vd0aH4gtrqcIBEcwCa74qaMpOch0d6STBUt
	swg0Gi2IpOrO2qBJHkNlcjPTDnrPSLOC4UZQ801YoNv/DoGuZ8Q1JkBS7TQFrw==
X-Received: by 2002:a05:620a:538c:20b0:949:c271:8a93 with SMTP id af79cd13be357-949c2718c9bmr4145448185a.27.1795973284308;
        Sun, 29 Nov 2026 09:28:04 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm2350946185a.35.2026.11.29.09.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:28:03 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jonathan Cameron <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
In-Reply-To: <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com>
References: <179591783777.39.15448655394533903125@rizvi.nu> <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony 04F2:B872 secondary proximity sensor
Date: Sun, 29 Nov 2026 12:26:44 -0500
Message-ID: <179597320466.39.13133294134105261462@rizvi.nu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-11-29 at 06:37 -0800, Srinivas Pandruvada wrote:
> Try this:
>
> Replace:
>     if (state && poll_value)
>         msleep_interruptible(poll_value * 2);
>
> with
>
> if (state && poll_value > 0) {
> 	unsigned long max_sleep_ms = 120 * MSEC_PER_SEC;
> 	unsigned long sleep_ms;
>
> 	if (IS_ENABLED(CONFIG_DETECT_HUNG_TASK) &&
> 	    CONFIG_DEFAULT_HUNG_TASK_TIMEOUT > 0)
> 		max_sleep_ms = CONFIG_DEFAULT_HUNG_TASK_TIMEOUT *
> MSEC_PER_SEC;
>
> 	if (poll_value * 2 > max_sleep_ms)
> 		return -EIO;
>
> 	sleep_ms = min_t(u64, (u64)poll_value * 2, max_sleep_ms);
> 	msleep_interruptible(sleep_ms);
> }

Thanks for the quick reply!

I built and tested this on the HP 8EA2 laptop (with (u64)poll_value * 2
in the if condition as well, since poll_value is s32 and REPORT_ID 17
declares max=2147483647, so s32 * 2 could overflow).

Good news:
- The multi-hour stall and rpm_resume() D-state hang on
  HID-SENSOR-200011.6.auto are gone, and the working 10 Hz proximity
  sensor (HID-SENSOR-200011.3.auto) and ALS (HID-SENSOR-200041.4.auto)
  continue to work normally.

However, testing turned up a side effect from returning -EIO inside
_hid_sensor_power_state():

Every read of HID-SENSOR-200011.6.auto now triggers a runtime PM
underflow in dmesg:

  hid_sensor_prox HID-SENSOR-200011.6.auto: Runtime PM usage count underflow!

Tracing why:
1. drivers/iio/light/hid-sensor-prox.c:prox_read_raw() (lines 93, 103)
   calls hid_sensor_power_state(..., true) without checking the return
   value, proceeds into sensor_hub_input_attr_get_raw_value() (~5s sync
   timeout -> returns 0), and then unconditionally calls
   hid_sensor_power_state(..., false). Because
   pm_runtime_resume_and_get() already dropped the usage count on -EIO,
   the paired pm_runtime_put_autosuspend() underflows on every read.
2. Returning -EIO at line 146 also runs after sensor_hub_device_open(),
   atomic_inc(&st->data_ready), powering the sensor to D0/ALL_EVENTS,
   and atomic_inc(&st->user_requested_state) in hid_sensor_power_state()
   without unwinding them on the error path (affecting callers like
   buffer_postenable() that do check the return value), and latches
   dev->power.runtime_error = -EIO.

Two small additional notes:
- Capping sleep_ms to CONFIG_DEFAULT_HUNG_TASK_TIMEOUT (120s) could
  still let a concurrent reader in rpm_resume() trip the 120s hung-task
  warning if a device reports e.g. poll_value = 60000 ms; capping lower
  (or returning 0 after a smaller clamped sleep, e.g. a few seconds)
  would avoid both the hung-task warning and the -EIO unwind/underflow
  issues above.
- While unloading the unpatched stock module before this test,
  modprobe -r hid_sensor_prox also hit the same multi-hour
  msleep_interruptible() stall via __device_release_driver() ->
  pm_runtime_get_sync() -> hid_sensor_runtime_resume() once runtime PM
  had previously been enabled on HID-SENSOR-200011.6.auto (woken by
  SIGINT).

Would you prefer:
(a) clamping the sleep in _hid_sensor_power_state() and returning 0
    (no runtime PM error/underflow, e.g. capping at a few seconds or
    half of hung_task timeout), or
(b) keeping the -EIO rejection, checking poll_value before
    sensor_hub_device_open() (and decrementing user_requested_state on
    failure), plus checking hid_sensor_power_state() return values in
    hid-sensor-prox (and other hid-sensor-* callers)?

Happy to test either approach on this hardware and send a patch if you'd
like.

Thanks,
Shan Rizvi
