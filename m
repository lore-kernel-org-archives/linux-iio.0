Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014486;
	b=bVuxux96drziFaeUEyZ/4Fxo+1BVVQHp8+CS07nwz988kiiVczp6wKkrPCvM43Ul9V/h
	 BMOLBC/cgsrCjVnZaFKpUuDcw2wFSkSjbPuTuFEIfqgwlkYV2+ogG6avB1ZawNxggMr6w
	 7Yi57b5+5YyHTe9Y8vftkjFFaSFpjt2w8b02qIfk4WeI3WW+4MAz1mnaUgKS0Nasj/h77
	 G/vaU/uY3S4gSAv48Kw8Id8HoplcccGMM0w1k0bbj/3Zi+ctBvRRJAEMAej9XyhafV4ZP
	 qgMOLkp/EAQB9CQbzsZzPNZI/sZgcoaoq4bpTRN5xtStuN/oiocnbAagKebrPayWQxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
	b=x6cyBySNUstUV/hBlI+rHdAz1vLTCvAs999YhVfYI+C+yLQgfZzJvi7Lb9tGUTJ6Orai
	 Yn3ytFwLEIa2F/+vrNq6LVqIKC89FpMX3NDkUVygqi3BPIydZiJTL9pvdGrrMN0imzjLq
	 4+8A96384ftFttk1L5o6l5wF3wM36d/0xqCT9ONKlVRhQOmMnkjPe2afMvUgITXVMY4C9
	 pxOqYRUzNoBOHGl/iM2mYe4CRpnomGJY2MUHFL4FlVZx8o4SjkkI5ha6SzdGBiXzvlnUR
	 59BNBiPhSY4nAfBF1CubGkkwRbBj+isDIU4hhaQ/rhcXo+Nf1lt/QJ348e2+CoLgZrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0Gky+97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AF1606A68A
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 08:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AF1606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0Gky+97
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1769921a12.1
        for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 00:28:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798014484; cv=none;
        d=google.com; s=arc-20260327;
        b=Cpl9Z1mbFWaMd1HUy4onOp+/TSzE+1En/tJpSf5+BbpQXtNdeK5LmMZV+9rP7s0esg
         lTXA4ZhdopzEfZDN71aEUwa66ofmJQJz7j6jOJpoTOSjJpvFPU8YjKkROceKpidLJqlM
         i2KdjXzUVsEqdBWcVVRbBJHDcoiEHw25xiFxO/0/utlnQmVHUVWWGLtSgiqw9H2+wEen
         emqP0puwkqAB4lMnAmG3nkkSkZsxQFS+VzaXwbpZ0M5WFWdlpoUr9gCJKPcBVnqyiwbE
         e8zUsc8HnskRX6q72A93jT8WfPyGJdI+xNejjF/ppjb26P5cS3GNrRhGs3TjRW4glbuA
         cA2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        fh=zHr9PxgkFecv63ASzte2TIL9gqTzsjB5P/pTnVAyDiQ=;
        b=RaQmwptKy9beRA5f/PjIRMA4AxpeJvsp1fhCtqKh+p1nLIETTdyN44NIiSsiBP8cne
         2GwzL6OXai7qYwG/lkTmPbqu0UziSoWZqnCdr3dbRqcq1eeNWWeUqX5A5wppb+wf+gDQ
         K86g+h2q0JNTQRi5yIwg5IIiLXwNq+KGe03R9eRAkEsZEckUd4atKQtbEzc1DGME7fWh
         LDGom+e1NCfjjpDpIZR1qbedflr6ZcQZoiS18UpWv1AR1LgGUEIOmysD+hockzA2u2zT
         REo/8/99nYBSDMv85RrlF4SMQBBx8kYzQxfbdyjTbGCZzqsnfxXi7J+qgQsCmGi/E2Aq
         lsQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014484; x=1798619284; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        b=S0Gky+97hMa294pwHMbjI4wplXHilbPEaty0zlcHVgFW9em0ozxdxo8CiuXIYSvJba
         EB0/rGN9/BDI3RE7Y7MCx3XJt8Q9BVYnye6URjipXUblnW1Cau08RTvWMyaJ9QOFUWeR
         OG5LljZGNWk3Dg3iHLPtI4Rlio4gS078OS5+JSjrPtyznEG/+MflZPWVDZM7FK44gcM3
         lUa1+7lb42DW4Bf280IgcFsEleFMsR0otuzc0PkZCCM8uSbLxJ3iySKC+Kt6e4Eny40I
         h6q1oFobaCo0m0lJEgn9IlKShGy4Uzdcx2IzK+8UKMi8ldYWqPk+CFoCzBwU6eYIePJW
         +Gnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014484; x=1798619284;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qjCxVyHvShztq4oQTigJQsqh6iXKWm5S772LL52gXaU=;
        b=aOn+TCfFRW0JOFjseCdumFl8FHKW47Cuyg0Lt+myJ4hOB5pUUJxslSsc/Q5FTUD3ao
         vKZjLi6GFH3o/cRxxb/FNKtPrUGGclaTJleTcS0mjtFaOfCN3U1WUz4ebg0uSK5gqKf+
         CHxpZ0w/+Yl5+wqhoII7/tgswIPCVwfsXNncNvIYiGX76nn/gi8z6woa+Ca2OVQSdt75
         gc8y/wl5/BM7AoaKyRwyhIR+I4H8Vyc7kldGgx4Ny2MSugORavg49EFW7GyZnahm/0ui
         hjHXcIGZX0VepQwy+43bryW2RDPg/kT4UsRy/u82q5YePXr0KdNAfldmDLzOxRLV9pBe
         ccYA==
X-Gm-Message-State: AB4q+uGwbI+AK+jaZ6Cv8fk+1kXb/SDoKc8An3r/y5YTuYgk4rSQk8zV
	ttbNBVcfspbMH+hS9l8cQ/D0AWtkYmzscF50lyvJ9m5yHZazj15xsLI5zPhlqPBU5wjSZuTP28X
	OwqI8eSJTJ6eVyHNzazWhWuIa5VcesaM=
X-Gm-Gg: AZFdTZd7y0L6V8m2IRnRcQ7+TBnHepCWrZ1YDf+pcVk2HQTxjrac9Euu12DadVho47t
	AKfFxja1TCHCPH//ePPxP/93JvQKhNyxpSMIjq9rTG43fuGfqShArl3LV4CcrzR07ujRJtBV8nu
	WWinp9RCjl+8aA6Hb4LrprqkIhaL4jHwuz1NGOdeyhw1BDxOJ9eUIEcmF/tGjarD4TofP1nYUad
	Jz2Lj6X376/aOogWcwhRoxSx4CktPe4fdkP3hdEUoJcegMW5ydE0+1mQD+OlarP/KnAYqbjSi2P
	/Skb4TG8a3iZ8pK6QHEvKa1u7BylrTOLtN6ascozKJX7YdszMqWjR95gxeZJXaqVOhHJg9tuCf+
	b6iXSEqygRJeHXdHLqhI3Rw7ZsEHDHrCitegbiOQQxLkHuOKwXb5aILUcCrwC2G8wuboyS4PKhs
	mQViTw99Srec/tIhewISVjh/dOdMNLYLp7URUUC6bVs9uUyTyrvhQpajgSMDQ//5gg8gQ=
X-Received: by 2002:a05:6402:3646:b0:6d1:f290:a91a with SMTP id
 4fb4d7f45d1cf-6d2fef25e69mr2578802a12.10.1798014483929; Wed, 23 Dec 2026
 00:28:03 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Olivier Tanoh <olivier.tanoh19@gmail.com>
Date: Wed, 23 Dec 2026 09:27:52 +0100
X-Gm-Features: Aa3M54rdcfyrpl0-yk1li90BYFQjTHPi-3wkwA24P_HyuCtsUpTKz22Cg02cemw
Message-ID: <CAM49wQuG9Bj+zvCteoBRgmJFV=c_F7x+PNkUf44UC1jFJMz7pw@mail.gmail.com>
Subject: STTS22H temperature sensor: hwmon or IIO?
To: linux-hwmon@vger.kernel.org
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux@roeck-us.net, jic23@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Resending in plain text, the first version was rejected by the
list because of an HTML part. Sorry for the noise.

I plan to write a driver for the ST STTS22H, an I2C/SMBus
temperature sensor. It has no mainline support today, only an
out-of-tree IIO driver from ST. I have the hardware, so I can
test the driver and maintain it.

- accuracy: +/-0.5 C max (-10 to 60 C)
- high/low thresholds with an ALERT/INT pin
- one-shot mode (1.75 uA), or 1 to 200 Hz output data rate

ST lists wearables, smart home and HVAC as target applications.
However, the feature set looks closer to hwmon, like sht3x or
aht10.

I intend to go with hwmon. Any objection?

Thanks,
Olivier
