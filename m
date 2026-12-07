Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633596;
	b=kpZzbRNUJGoTRqe3IwI97ix4/fi5u+C5RavUaOSCtWHlQnARo9J/hDJUarbk+BNCkY2Y
	 7tUF4rX4pgQ0XaI2P7dVZ+DYKDK70vw6C1a+Ssfq+BFg8LWT9yJuH+mKGJwMIGQdWgqFe
	 cr4mXoIFPA1dQvFSx8Eue5yknzhJuHVe9e/nYEVsbMUPHip5nZgCCTp+1PJfwmsELfySK
	 e7BlrtGZ9OkwAVHNxheA6r1C5KCoNzXCMnANMwZgQ9wjsqP3C/Jit1o6yR9hoQftnwUIE
	 H3jZ3sGXxGWeiKl/+APYINlZe/UdFl9o8SXLPUPx0DSC6ykQ2KHR4MD9hnk4TlYXTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633596;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=L9ZJeuB1JAvcWlB7tzzN08EX33QE3P3xeUYHQKtafTI=;
	b=wDRzFa/OfbHh1XBab2e9vHD49LEhL4CRGP2j9hGXJ/MfVEWuyNFUk0mGBF262YlLZqCc
	 gGh/NMlVofwQbk7nU2QGnGBNRpHK3k2Pa97Kdj0iOsAQkW3hDVytv4WRd2Itq42bfd6pU
	 Cr/LvRdQwwMLJs3Wd84nSXW6xpliMVGGT4k55KLc5WDz6KRjoOb8hLIrrSTafPZUAOxkD
	 b60bSKhO57Na/JKqb6DN3ExAcF+BMxgvDZj6ob7WKBsQIz7RD0HXIvGdY2rVlNj3+T9fl
	 7gBYujaxBPHsovrh0oA8gGOagNDDz0cWtI4CTyO4fel/BqnauN/V0IwOdb8yIhRR19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ld6bccLc;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B5C606A330;
	Mon,  7 Dec 2026 08:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B5C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ld6bccLc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796633582; bh=L9ZJeuB1JAvcWlB7tzzN08EX33QE3P3xeUYHQKtafTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ld6bccLcdPoP5+CZb+maeZ+N7WgZGDAsFqZXkqBtd4sPNMUFM6AL7QVWg9/Y1Sn1C
	 61qmzFfUvR/OHHahES5GFozprBoZnGrquQdrLcUiMZodC81fv3zxuYdjQXT3x8ydg8
	 dhOhzxANzf5VBCOUkqNnAYzEgf/AbF2byO9Uhnlo=
Received: from [192.168.123.32] ([2408:824e:2703:9a11:534e:5a92:e3f7:7e0b])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id D3B864ED; Mon, 07 Dec 2026 16:52:59 +0800
X-QQ-mid: xmsmtpt1796633579tqs9zpbm0
Message-ID: <tencent_A20F8078E11E11F080D98A96687E205D2A06@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25G1RL57uV4y6LcqtYHYt2PM3gRGjKjseAE6mf6iOvf5nAqRVPWGH
	 e9/hLTOV85tI64Zmvo4EP5GdwqU4Ub8A4UIlfHo9kHCXdje8Utsc37QzH9S0Ev+i3MY3BeDHpe3l
	 rfvYBsbqXN3CLgIs8zNwA6xypIBZvrZMNJIT/rmzbk4+uI3/qjJ+H1H3HKLtUrQRYgREauQ4SWpT
	 Tcf0flE2DPay3zZOSHdkBgxUVG8eVDK1vlWZqVqVncd5rR5nn+jnWs0FJ7tbfJvLxG/J7dc2ypAl
	 V0+Sste3LiRoqKWWwsjjjAoEk4qtz3A+8ICBGIassTs6UJkq1us0pXQsY6yu/hpXj4iiX0YqQnck
	 goSgzaHVpNq7cBJqrw4VdWGrtBzXQxAUKUNhmmsrOCcyDTJ37B8LUr4NxQ9cP3itEuYBfWXPFZyP
	 v4VFcc4umqx5Yqd+fnqHas/LztAQ3Hw2vkD/v1v+XUZleq7JOHsNVJ3lkhcIC95MS7aWivhZ4cAZ
	 +K8EJqdhT0Tka+awxi3skaIc5nVPzbyU7a0/hWyu+l2FTxYOjtvyOmSvvrEoRFl2ovomm5R/hnDt
	 cD9LlMRN+s8BALxRPVpn0byutNW99GMwhdevkGS1LnOz4ku+du5HlKY88HQsrMz8RuX22cVN+uqD
	 iAu3W2tzAAr0uwCRQbs8rb5BZ57BNWOnuQ2ZFaPx3Mc/nqSqfDoNo1TYjj2QLI4hOh02xbnbdMxI
	 Qt0ripSMVyPHQQYLGsDRkjnrMiqbh8AoMojyfNoT7sOSw95i19eUnfhRzO1zKk7U0Epi+LJ2KlBA
	 6cF0aiyXm4rhWOcP//rrFIRu+x8dkn26qllP0lSYMH5Dq8e9v+IQ7oBhivH+snfkjCFm0XIr/62Q
	 sg2Df9tFXcEe2cZahO1e6VWB7gAEZO1y6W+yMG/FvykB8KcnpDGALRfYJPQSLjrxH6bQEsTQRKxX
	 c1E78On7yK7NmegU9AOT4dHM66lziawN9GrcpqCxHq9Ujft0WzHNuIybcN/6aTFU6n36x9G2nd8X
	 +ijaBCrPQMgKD3IbvldGpxs4kgtd8/xa/V4dT6WPhwZtoYyaHibxYmADjwvhwAw7IloETBhcj86Q
	 C7RI7VrK+t49rpvro=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: NanamiKite <nanami@yosoro.hk>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Date: Mon, 07 Dec 2026 16:52:46 +0800
X-OQ-MSGID: <179663356684.178134.4802979154656526887@yosoro.hk>
In-Reply-To: <20261206222749.1947f38f@jic23-hlaptop>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_9200994207A2F601959504D19340EC540707@qq.com>
 <20261206222749.1947f38f@jic23-hlaptop>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jonathan,

On Sun, 06 Dec 2026 22:27:49 +0000, Jonathan Cameron wrote:
> Note that for an RFC I would have expected to see questions that needed
> answers or some other explanation of why you consider the driver not
> ready to be considered for merge. Makes sure to include those for v2
> or just drop the RFC tag.

Sorry about that, the questions were in the 0/2 cover letter, which got
split into its own thread because smtp.qq.com rewrites Message-ID headers.
I've switched to b4's web relay now and will drop the RFC tag for v2.

> What works depends a bit on how the hardware deals with it. I took a quick =
look
> at the datasheet but please look into this a little deeper.
> options:
> 1. When using buffered mode we assume fifo is in play and that fifo can take
>    one of several forms.
>    a) ODR is same for both accel and gyro and we get them in same order eve=
ry
>       time (I think that's what we have here?)
...
> I think we have the easy case, but I'm not sure what that means for
> the ODRs here. Are they just about filtering or do they reflect real rates
> at which data can be read?
>
> The quaternion support is probably best done by just leaving that as sysfs
> access only given it runs at max 64Hz.

Turns out I was looking at an older rev 0.9 draft before; QST has a newer
Rev A datasheet (13-52-27) out. Checking that, this is indeed option 1a:
when both accel and gyro use the FIFO, the datasheet requires them to run
at the same ODR (Section 8.2), and the FIFO just interleaves 12-byte
AX..AZ + GX..GZ frames with no tags (temp stays at 8 Hz and doesn't go
into the FIFO). The ODR bits in CTRL2/CTRL3 set the actual sample rates
(derived from the 22.42 kHz gyro clock in 6DOF mode) and scale the LPF
bandwidths along with them. Rev A also dropped the quaternion /
AttitudeEngine support from QMI8658C completely (0x07 is now reserved).

So I'll switch to a single shared sampling_frequency
(info_mask_shared_by_all) in v2 and update CTRL2 and CTRL3 together.
While going through Rev A I also noticed the 6DOF ODRs changed from
29.375..7520 Hz to 28.025..7174.4 Hz (measured ~221.7 Hz on my board at
the nominal 224.2 Hz setting), and +/-2048 dps is marked NA on QMI8658C,
so I'll fix those two tables and update the datasheet link as well.

One thing I wanted to check with you before sending v2: Rev A Section 6.3
mentions that in non-SyncSample mode, reading the output registers
without synchronizing to the INT2 DRDY pulse can race with a new sample
update. The chip has a SyncSample locking mode (CTRL7.bit7, Section
13.2), but over I2C it requires disabling AHB clock gating via CTRL9
handshaking, polling STATUSINT + waiting Data_Lock_Delay + burst reading
through GZ_H on every read, unlocking/relocking around ODR changes, and
it can't be used together with the FIFO. For an initial direct-mode
driver, is plain 2-byte regmap_bulk_read() (plus a one-shot STATUS0 poll
on the first read so we wait for gyro startup without stalling probe())
okay, or would you rather have SyncSample locking from the start?

As for all the other minor comments (including dropping L: from
MAINTAINERS on patch 1/2), they all make sense and I'll fold them into
v2, keeping dev_err_probe() inside chip_init() as you suggested.

Thanks,
NanamiKite

