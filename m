Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979925;
	b=HzfZBIQHrNPRFGXnJj9bhDknyJ9PE0g2IIu9dPVNP/hjKGFW+tMzrCQYmXGurkM65Wow
	 xNhHHcrC69k18p9Ws/WH6yjZQMEXhKRCsc5NhWMccnlaN/dtttpcyfhp2qCeg9Fj6tJ2B
	 4s4rZbNUSQFfQQsLqbh0pkbMUt8j94Hg9eBpE/HKJnSeJLf/QPiDno+OJPnpGZlwAzjMy
	 Fpgqq6JNiyeNnQqZbFQygvYgVmeJAfm5NRUTpYAJlRvMoSa0UY32NMmtajM1qQLIE2yNj
	 V5PYwCAIAMcfr1AwNXctVp18IWXf0FeLnf+q72g3Ybcrl2vwTDgem59Fx5kI3buuo1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rv3h4QCAosG5H8aF6gAS4Xq888QIlXWH7GRFD+ZbzPk=;
	b=2XBophWsh84JjQMKQdXRzomEJn0tN/lcEqSch4Hkv98Lcg3wBDQokLJgtKiY90bN8lYq
	 QmK2XSbmPZHImEVYPREEmvfAzye0uuohtEc3dXL09MEm5+subwKYNXy7EFZyFfeDhpZLN
	 xgiEBC81A0JJKO54XG0DcyEBCdK2dpbWSlkrX/Fd7YKYwrC0FsgOWNrNn+VbjYn6lPb1g
	 7XgsyzW8aXqELjJvPbxnWVATInI7wYcDZk7cPQJPq5g1Wpqmo/kEKbtPIfqOrZxPCbe6t
	 Kgy0TMxr6viO6BnjZsCjEogWxztRVpEfyhsxPUd0vVWXcb0C6Co3RjcM/VrhTD3AkqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M1caG6Jn;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450DD606A31C
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 19:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 450DD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M1caG6Jn
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f20b304c0so887124085a.3
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 11:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1795979924; x=1796584724; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rv3h4QCAosG5H8aF6gAS4Xq888QIlXWH7GRFD+ZbzPk=;
        b=M1caG6JnweAwCDJjmclRrsHi0kETzi0Jmz0VBhQxlRDz5oMcn5l1VPuurrc6YtUeUm
         Tcw7nVf2SHCX9RLVPAyEYATtcpcJPyAgMfvarL0ogszU3gtFLtSI9wguQRFYB6oPLF5D
         K9lDAYyh6Mdx7xBMVOAkChwONI8+Rvo85xC4YFTLih/FsAxtqJ99B55fVucdFjQ52Aas
         ckYemlftTqSrCyIJHz2Nkc+j6lluIQ4R92UOrqjEYwkFcrSPZ9OiZUGJvVnNz/7uS+2o
         EwIQ3Th45AkW463YMJuv8hFPGN+TAYDCbg/fEU5YZSJsvAuz6WRB4lOBVe72YJ1cFZp2
         34Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795979924; x=1796584724;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rv3h4QCAosG5H8aF6gAS4Xq888QIlXWH7GRFD+ZbzPk=;
        b=2MkJuWFOHtvgEUpoQH0to1XWT3HnyThOTH5/OMnF8CjwWjxUt2xU0CtJ8duZUvohHm
         EW60BW/+dvU5KHfkCPtS04JpzRhx/pXAQh/8/VTE+CkYaMnW2FHuXhg5UDEp4431x7oL
         Brw1TTJD7plAf60VLG0VEkTUzZUzO6+0qHNXth5ILPgiRG9pOgWmUGX5WgfN3+YmuWQM
         q5swkcP0io3JeyDlNcHfPNiUy+vzHeqqrOjY2KZ8ZLDIw6WAMDSlPb+41OB4BI+dAh+i
         7wgmxzvO1RmggvoIU3+Y2pDXTfLyqoHb9qjcp5+38wVduF4ytiwWDwNajH3+U1xtAQmp
         3eKw==
X-Gm-Message-State: APuU4Z//pPFLO6bA9tfIGxr63pvaWNm8kQ9XHZ26dhypXSZ8Xhopia+F
	AsRv0CPVXj/i5qeaQ61keupf0XY/9CsJWGIyy7f1wjCsQhD6q+IyOarl6Tjyst3hNW/71XdILOY
	Hz76OW6s=
X-Gm-Gg: AZFdTZeIMc3LWJbwzpIbgOMAM1H9a7Ab/+KQ04X/gE4yb1Y9RVtuDFD1RXp4LiiMnbq
	J7kd2C9FcdcnYvxPBmQwzKNMZBIfGkafA43qEOETpAwDwcftGyKff4KyyK5/KdXMRSywTUse7C9
	v6RWsHEpCQG/hbT44aLVrhFjHxzpXvjGb6Rer9F9n71wjP5yxhK5oPzm1mheHiGNEQDBCo2ptzo
	ljJJBwTT5PwQohQ7YuiloJuS1ENDNFj6q/60QN2tk6urAglHNXb2kGJVhfxPz0oXJPPgSVxw2xk
	EirOkYGxCymhhgDgwzQ+oXAY1Y3Nz0/bDefF/kIOwfWIcHof/gv/kbb9P8mLWep/wkVd8dqCpN8
	vF1C370SpuMGCRtEmweGI1hUt3VJna0t7Xhl7wDZNn8us0EeWuAXub597N08W9qLTnJrlg8Dqa9
	AhHbgNJGfAXzNBfs83vAKZsGIFAheJik/zrwQB2HlJlyGg4XXdH321qML0+vVdQsLKUwDSvGYQo
	dn1IntVQtgSgVvOuUI40g1uSAANc3fodolNVS0qWhpZTX1WrLQjnYGvSuhogXOexi2xVRtbRivx
	7/KXv2Y+bpSyhEf0xGb50raF7PyBunqbU9AMgUN+uvvjNac7V9bmBupKm7kZTpkFTdDAvTByf9c
	P60/JsYs=
X-Received: by 2002:a05:620a:72c6:20b0:949:bbc8:4965 with SMTP id af79cd13be357-949bbc851b7mr3888737085a.60.1795979924236;
        Sun, 29 Nov 2026 11:18:44 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34d427sm2327235785a.9.2026.11.29.11.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:18:43 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Jonathan Cameron <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
In-Reply-To: <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com>
References: <179591783777.39.15448655394533903125@rizvi.nu> <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com> <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony 04F2:B872 secondary proximity sensor
Date: Sun, 29 Nov 2026 14:18:28 -0500
Message-ID: <179597990855.41.2142056846322501706@rizvi.nu>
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

On Sun, 2026-11-29 at 09:54 -0800, Srinivas Pandruvada wrote:
> This may be better. Try the attached:

That works very cleanly on the HP 8EA2 laptop!

With invalid_sensor.diff applied to hid-sensor-iio-common:
- HID-SENSOR-200011.6.auto (0.000100 Hz) is cleanly rejected at probe
  time before any iio:device is registered:

    hid-sensor-hub 0003:04F2:B872.0001: Invalid sampling interval, will cause task hangs
    hid_sensor_prox HID-SENSOR-200011.6.auto: failed to setup common attributes
    hid_sensor_prox HID-SENSOR-200011.6.auto: probe with driver hid_sensor_prox failed with error -22

- The four real sensors (HID-SENSOR-200011.3.auto 10 Hz prox,
  HID-SENSOR-200041.4.auto ALS, HID-SENSOR-200073.9.auto accel_3d,
  HID-SENSOR-200076.10.auto gyro_3d) all probe and read normally, with
  no runtime PM underflows and clean module unload/reload.

Tested-by: Shan Rizvi <shan@rizvi.nu>

Three minor review notes for the formal patch:
1. value is s32 (hid-sensor-attributes.c:516), so casting
   (u64)value * 2 >= max_sleep_ms avoids signed 32-bit overflow for
   descriptors with large 32-bit Report Intervals (REPORT_ID 17 here
   declares max=2147483647).
2. Applying the same upper-bound check in
   hid_sensor_write_samp_freq_value() (and checking poll_value > 0 in
   hid-sensor-trigger.c:_hid_sensor_power_state()) would also prevent
   userspace from configuring a hang-inducing sampling frequency after
   probe or passing a negative error to msleep_interruptible().
3. Minor whitespace nit: "value =\thid_sensor_read_poll_value(st);" has
   a tab after '='.

Thanks again for the fast turnaround!

Shan Rizvi
