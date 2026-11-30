Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060759;
	b=WnF+f+Vtzgd9hwOs29npokJ7jpr5h1e5ZdRmXdMyjlHsScDC1/Fi7uQCPTtfsFQhcl//
	 +mV6+crvpiuarwdKFylun2ew0LewKUjBFsB+qtR+GZFtPm3b9+LAKi4Zq300Eu+65q6hz
	 mL7kSS7gTpRxzabHlRv9JT0wZFZGvOWwf9VBIL+5XuckeOYrzBZ0eyStikZt/lGC1uiwd
	 eD2Yv4k/CZBgxEQyLLee5MAOLn8Q1Sma5AT+P4ivefll2aUTqGKubfekVB0BKyY7SNsVO
	 2uzncen/cH3GLRqaEWMmsgEN/Ig0+mbMTjijD5E6IG9kqFjJIaROSc9L+ZyuIenrhYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=yAUyw4NvS5CQVCrDsoF6Lj1X9loTx6D/HKw/2nvhAxI=;
	b=vZ1iOo5CVXKLI/QvdBzga4InBGel15JQLJ6YWLM7FjOUp/bYuvUuajj8xd0PJZ+BUD8o
	 emmBN4U1+B7ObUwYlh7FYZT4ap04IJprJn0tINvkc8YWTjP2PD0CrT9R/Y7MX+/hdvBTe
	 CyMYezrKg8SwDrefzg+GQJTZ8/bZPPqypnAWkBjAK96kPqCHg+BM+NeEPsZAczzGJJpqZ
	 mxXbHkUlib9ZE2BQif1JSxBvCEKOIrRwQEOy5TETDRvswSjrnOvywRHptgfAh8E36kpt9
	 SbLOiiXBy/A3AN9RsHVsS2R/BCNHDj+SBvYeBB8J6yn+M9oynq5f3ZVbLwqBXyz+13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="aUnpV/0o";
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CC9606A320
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 17:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94CC9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aUnpV/0o
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949664ee41cso1115835985a.3
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 09:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1796060757; x=1796665557; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yAUyw4NvS5CQVCrDsoF6Lj1X9loTx6D/HKw/2nvhAxI=;
        b=aUnpV/0oR6mPxxzuk5ZYya6gmVNIKo8E9IvMl7CTE6tB++7+k3en0YO4JcnUQz2GuC
         KGhGPV8dtmyCOeNhqIR1EnEJYKbhdfQrn9yGmJzr83LzTV+8nXBeZh0yse3CdhZoGHHu
         8IC4SVuD0bpPgqhMX3yuOtJMYoFoaGtBTZvEo9/ez8ET+LxkutaMxQYnSagNSZqRQ4La
         sTdS6GlXrsxqAkSLfvfbD0DDL1hZlmP0WIDKswvyu+aT+yoHWuUGlxE3sQDLoLE8NHZZ
         tgSHRgku18UgqdG5GTHrZMfpv/U8ZnSfdclrvQSAYgE1RpNMlCiLp3rRJJVNvbf5nTC6
         oDpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060757; x=1796665557;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAUyw4NvS5CQVCrDsoF6Lj1X9loTx6D/HKw/2nvhAxI=;
        b=ddQEPr9gykZDbOI+SR7V0p3AS6QkiQEASytyin8h6R/RFk4s88BkDoo08CPit9NpO+
         IMNV7jHVlB0AA2Y9kkz7IedAqsTShn2GEFEljZ2tasx6zBYZnyrYb5BnRYRmR47/6+FA
         OkmruKMOf5e+e3dikHCYjTL8NmnW7aZYzDJLT5jF4ndj+o3kasIYFqBKf275qpUNT8XK
         kEAM/JSYH+eGJDbvF2JWd+yw7kRdalcCseTB4ED1/a/h7M7Js7cVD8zJnSBUWonrIPFq
         4sEj6EdFrix3lmnxiCJBsSPJybZNufWJYERl2K+vUnQdyW/GJWIKRhDg7Y5IrAw5Tfzj
         MKqg==
X-Gm-Message-State: APuU4Z+IEi64EOQzQZD93rNfkRtwtacqC58HrpplXJNfUTO6GnFtAf6T
	ZprFkYNnVnYN5P9BLZSGsmaPG4FysTPBhSQrKsCWi0gMCGnobvlQ1NU4qpmj17nTJTjw/q5ybiC
	xaW5Z81Q=
X-Gm-Gg: AZFdTZdqj7gleCNEav6C2LY1cTMP65Qb0uOl3gGEMNR31sMJSFVrjbAwGyySwC+G202
	bsXdQlbegkm+bbGxpKIaLs6qEHungnwGeiHmDBIc+xI1hCSwPqsxGDxitCa2eRkBxCRtZT7DZi4
	7ygxQVNo4Z53GW5cPWCkxyAL78O4p7w7ooOiGzE/pmNBGBX797quBN6nP2I5dXZIqIsZ5wyr9Lr
	U8vooiGt++0t7DW2e86DURInXQSzR+O+50bWj44K3QYiJ4vRysrRkdR2SOGRdOMkqkItoPsZI4X
	XPpItVx6Cqb4+ZcY2j5Uu6I9+Z2JBKFZLsMgUrz3biPdDX3tqiIcHAJ9/63vV2yTldie3geaqWq
	zG0dvv9S8QrNQnumsAfsvS5E9FHIb9HAwS43npo6Y4YDbh0vSd8ePt647UWyd7Pdo/5FUCzPX2v
	uk1bGManD5ZZLQuTGSX3Ncec5BHX9j6OtHzk3xy6g+NKMJIT858ne5fSiJ6mTAt8SiM2snpcEVI
	wULQ6n2wwJOjTNJWX0qv+z5llW+1K5WIbkzb7y7nLXGk2eWYUrUntJBla6Gv4c32FbXWGayNzN3
	gcFAEGB3hA1aP82/wTHzxhew/TsAodLsGGKHsTpPaceH/Kpn04rxHhuGShzNTw==
X-Received: by 2002:a05:620a:469e:b0:949:7493:7c09 with SMTP id af79cd13be357-949bab2b324mr6203182385a.47.1796060756701;
        Mon, 30 Nov 2026 09:45:56 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949caf98d34sm2378758185a.2.2026.11.30.09.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:45:56 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jonathan Cameron <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
In-Reply-To: <62dfb2d336378b0df89799e6c944ba4728a2b37c.camel@linux.intel.com>
References: <179591783777.39.15448655394533903125@rizvi.nu> <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com> <179597320466.39.13133294134105261462@rizvi.nu> <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com> <179597990855.41.2142056846322501706@rizvi.nu> <62dfb2d336378b0df89799e6c944ba4728a2b37c.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony 04F2:B872 secondary proximity sensor
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Mon, 30 Nov 2026 12:45:55 -0500
Message-ID: <179606075544.1070896.11410129502695294348@rizvi.nu>

On Mon, 2026-11-30 at 05:07 -0800, Srinivas Pandruvada wrote:
> I think I want to fix by setting report interval rather than ignoring
> that sensor. Try the attached.

Tested on the HP 8EA2 (Chicony 04F2:B872) against 7.2.15:

- Initial HID-SENSOR-200011.6.auto sampling frequency: 0.000100 Hz.
- First read of in_proximity0_raw returned 0 in 9560 ms (runtime_status
  transitioned to active, no hung task, no runtime PM underflow).
- Two concurrent reads of in_proximity0_raw both returned 0 cleanly in
  10237 ms with no D-state block.
- After runtime autosuspend (4 s idle -> suspended), a subsequent read
  returned 0 in 9303 ms and in_proximity0_sampling_frequency updated
  from 0.000100 Hz to 0.500000 Hz (2000 ms).
- The working sensors (HID-SENSOR-200011.3.auto 10 Hz prox and
  HID-SENSOR-200041.4.auto 10 Hz ALS) continued reading normally, and
  module unload/reload completed cleanly.

One small observation: in_proximity0_sampling_frequency still read
0.000100 Hz immediately after the first read and only switched to
0.500000 Hz after the post-autosuspend power-on (likely because
hid_sensor_limit_poll_value() runs before power_state/report_state are
written on the first D0 transition). Either way, the sleep was bounded
at 4 s from the very first read and the hang is completely gone.

Tested-by: Shan Rizvi <shan@rizvi.nu>

Thanks,
Shan
