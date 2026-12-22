Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976358;
	b=nj/cZqhVu2e6ijhR6XwOXg5UzAiYrhjKS3et7mY6stSGVCAozQfleOLPQURKMvbCMs2L
	 uy2dBjZ/TJyLQxpWo7Ap/sV9dPNavFwHviaep96s8Bf91cxc3ASfjhlFV1j7UHkS6sOWQ
	 CMF71WJciSS4M2ZZkdTN5zQI4m3I1VswEpmxqMSNSBu5sT49J5KNxe//W/1aP6XUqAhg+
	 wbaV9IOQGH5lY6CseqNWzccV/wq1tAlesojv5/aSJ1gQ0ogxwJ2EyesGa5DhBFD/rRsqY
	 VIzFEU1n242HBeIvaI/rV5PDrx8CT2sROF50Bsv8Sn8s0HyWgWhF8TgwRJ7bRYHbZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976358;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=93qDsgZsVMnwmpFDz39nPUH0HMdI+HtXlcZNHpcC2eA=;
	b=QexqlSXBHy8jlJgY/PkffBK0zVpwelV3X/ptP+0mucTrLhDGryuvn5yHwCMUCh4QQF1h
	 vtPxtt1LNyFrqzZ22NrqGmY4NPG93BJXHIJiGWrOtYOgA+iGtb3wShwR4nCIM72sCqoWb
	 KWnrqq65gUWzmF59cA32/3v5bW5WQrpivNnUR8mPCiTH9KafKCf5bgy9K11n28pBCpdtr
	 DdhRLx8veJFK55jd5pqfzOccNptbKX22LTkJu2qQZaaa9Rws/3W4qBcsOkFwzq79IqKiB
	 MIPxbh+1aAZfrMPVL3zm/HhqaHNtAiqB5os7NVHSmdhlZp4BpAQGQGHuq2NGAHdOFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=U0bM2D8k;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EAA606A333
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 21:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EAA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=U0bM2D8k
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id g49ax5x4pOOJng7mex5XtM; Tue, 22 Dec 2026 21:52:36 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id g7mex7byqxnYNg7mexLJON; Tue, 22 Dec 2026 21:52:36 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b2af124
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=KKAkSRfTAAAA:8
 a=A28nrgJ7nHenuIUtve4A:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=cvBusfyB2V15izCimMoJ:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=93qDsgZsVMnwmpFDz39nPUH0HMdI+HtXlcZNHpcC2eA=; b=U0bM2D8kFb3t
	vFi9XAe+hfrizjwXcfmkes9WH9x2ZZWz77pAQXS06MvNft8cv8uNHun9wyhqPxvRQkW77vkHk72tm
	i+ihkIOU+ndR40yOVB4ItOwARUjiN3O8Mo60jOx/TYHevI44caSXF1gNwwq1BjkeCLqTs9uAnO2IN
	LDUQ7aGwyxa7q7e6b09eNUn5mqQiprSmPHYwT7EBy+QipcyEUhjCQeOcYOwbKzt5/S+ad8MQtqnCb
	GH3OIaTbEBXAS5zM7jZzsYg68SqJkr4s6t6qgUGjaqTc/NPeolC9C0jYJkRAED9/RdBikXKcbRsjL
	YykadjktU9j4gs3r4clq8A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33170 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xg7mb-00000000NTD-047Q;
	Wed, 23 Dec 2026 03:22:33 +0530
Date: Tue, 22 Dec 2026 13:52:31 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
Message-ID: <5caf8346-dfc4-4020-892b-3f8118d91d2e@roeck-us.net>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261220182029.64e4080f@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261220182029.64e4080f@jic23-hlaptop>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xg7mb-00000000NTD-047Q
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33170
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 12
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPHi4X7uOYQrWwxmrLcTHzP8HLKV5nj7pVssnLyK4lGbb54PXs1ORLYzPWljSi0Ly8BOd7IJaddsKLHE+M1sm0nuogX1QxBA06wC6tYaz3e3S0jk64J0
 Qvaj2LXnzoSQc05ErSvfJ1VK8C6PK+aiVqm3VV27e5Ov9Do6l8ljroN7f4NdxRluMy+ujEItxJ0TcJm2scXGla9N8+T6qHI8q5ctz2cgH4LaLl/J8Y+/VreY

On Sun, Dec 20, 2026 at 06:20:29PM +0000, Jonathan Cameron wrote:
> On Thu, 17 Dec 2026 22:34:01 +0000
> André Draszik <andre.draszik@linaro.org> wrote:
> 
> > The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> > and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> > measures the power or current of up to eight of its buck converter and
> > LDO outputs, and of three external rails sensed across shunt resistors,
> > using a multiplexed 12-bit ADC, and accumulates the power samples.
> > 
> > This series adds DT bindings, an IIO driver, and Pixel DT support for
> > the power meters, providing:
> >   * single-shot power and current readings for all regulator outputs
> >     and the external rails described in DT, the voltage of the external
> >     rails, and the battery voltage;
> >   * a triggered buffer with up to eight inputs and the accumulated
> >     energy of each buffered rail;
> >   * hwmon support through iio-hwmon nodes in the Pixel DT.
> 
> There are some hints at possible reasons in here, but in general for
> a device that is clearly meant for hardware monitoring, please add
> some description of why an IIO driver makes more sense than a HWMON one.
> 
> Also, please +CC Hmwon list and maintainers. It is good to make sure
> they are aware and accept the reasoning.  A few times we've made what
> with hindsight were somewhat dubious decisions on this!
> 
> +CC Guenter.
> 

I gave up arguing about this. In my experience, anyone who wants to
implement an IIO driver will insist to do so, and nothing will convince
them otherwise. That the iio-hwmon interface is broken (it was not one
of my best ideas) will most definitely not be accepted. On top of that,
nowadays you can simply ask some AI "give me arguments for implementing
support for this chip as IIO driver and not as hwmon driver", and it will
provide you with a large number of compelling sounding arguments.

Guenter
