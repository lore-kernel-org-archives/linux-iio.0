Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174623;
	b=CyebdZPwmdzGo4awAXfPvIeqgbGv6VJXWO86xXSo1RPU5bygve28cIwajszqsXzC5lEp
	 CDbC7qoZVcNabjwPVpDzWtasl3wALxyhUDnLja4n6istBLZKCA9OXZ+0P4j8/rVUpDBeX
	 LpL9ziZebUvjX9PgVEVaKVA+mLBhsQ5gVm8W/nMyg5wtRCbljzT7l6pvaV9M+HT3jTVAu
	 KukOdfCY9GgP5c0C0OwNcyX2Ya46fmCwceAetDSJ2eQp5dSuKwMMhKx0lcgQ3I6lAR2TT
	 9IxQMpWYNnHj9lANa8mBI+3LTS02ipEh0HMCHxdSBSdItQl8Uscx6Ahb9xzKN7CKUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174623;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=9nSccjcdEjrbW9jtRb7dXgLZhTUj+W+lgL5xMj84XFo=;
	b=pz6h1dr0gmkdhn2IcpqJn9q7IOYHjTMeZuYDdkpp8UlZOH+vXjGr0WJsU9DP2nLHFv7m
	 3bHExUGPJP6Ky4VRfLduRhqljWJuRoccIvTWo2h16nEYd/O/8y+a1LWqR5RRXPhq9Vwra
	 y4LuAwyJLx10351MQ/KJqeDHtG7zgTE5ZyUD/J8hqvv6tMTAungpQ8vVi+evD6rvj81Zh
	 NuqEEvpVcHyQOqIDng4nvYnBbyy5V+EouIKTCWvsInn8BbEDf59sZcRMC1fiuxXBgGmSy
	 tgCvg6c0jyAE5gwBIEBZr6VDpPYqy9B1Ijxb9Cy9TsDw80ojVPk0bGtA7Pc9+fWYQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OzH6owE0;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47305606A327
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 15:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47305606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OzH6owE0
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id ccctxC7wqOOJnclDMxoC67; Sun, 13 Dec 2026 15:10:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id clDLxFCayDPUgclDLxW5eH; Sun, 13 Dec 2026 15:10:15 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1eb557
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=xMuVnn1iFIHWjrb05jwA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=9nSccjcdEjrbW9jtRb7dXgLZhTUj+W+lgL5xMj84XFo=; b=OzH6owE0zJmZ89VEtbbbOx6vsk
	6p78GYWPRvXl/xbZVHM4EcZLAQd660kyQNG45Jt3OXQbst0F4oK6X36jccg4p0KnxPMJ1GhzciKz9
	rkOAz+XJGipF1Qkr0xxhnunQYzgi1G80Xt1d7xFQFDIxQrsBN/JqoTKG8ijzNxBbcl4FlUOy0IK2B
	lvgFQgHx+dJGoPX6xdTAnonhI2XWkPV1V/yhAZVwvwulkCUaOHvrFL86ASHuL42wah4JnLRQFdnbr
	io2HvD/thNBAAiot2oogh2LoHFAZaIQZWILwrlpaa4jcgtaV3H1La1eyjZ7r0fbuipxQ0GXIUBPh1
	TPcR3XBw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51094 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xclDL-000000036EQ-12md;
	Sun, 13 Dec 2026 20:40:15 +0530
Date: Sun, 13 Dec 2026 07:10:14 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Miao Tianzhong <3514767322@qq.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: SHT15: move to IIO or keep in hwmon?
Message-ID: <8d8857ec-ca45-4fe3-a18b-f47ef83a80d9@roeck-us.net>
References: <tencent_AFC2E4FF51249F80FD1CBBD4CC3C55EFEB09@qq.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_AFC2E4FF51249F80FD1CBBD4CC3C55EFEB09@qq.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xclDL-000000036EQ-12md
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51094
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJENtvit7rfH7zTUg0rf/82t8X5MGH2vmPF45dATXJKnya9t0hZnlFRGbJifDY08IdMY0imvQCm/45vSFZoTSrojg+brxMeDPAu8FFVlSFhitY8O4RlY
 FydxwROZktcX04yBa17LbVr8mrvhCJdeV6y9qbj0IhBBQYtuYw1rIPyrl63iHNRRCC0IP2B+JUWQcVVh2uuTgztfuYXHPkOwNDgKTiPH3dCGFxfL/u8SRYLB

On Sun, Dec 13, 2026 at 10:32:02PM +0800, Miao Tianzhong wrote:
> Hi Jonathan,
> 
> I am planning to refresh a couple of older sensor drivers and would like
> to ask about the preferred subsystem for the Sensirion SHT15
> (drivers/hwmon/sht15.c).
> 
> The temperature-only drivers (e.g. DS1621, LM77) clearly belong in
> hwmon, so I plan to keep them there. For the SHT15 I am less sure: the
> chip provides both temperature and humidity, and hwmon has no humidity
> class, so the driver exposes humidity through custom attributes. The
> device is connected via a bit-banged two-wire interface (GPIO), not I2C.

Please do not make up reasons for moving drivers to iio. From
include/linux/hwmon.h:

enum hwmon_humidity_attributes {
        hwmon_humidity_enable,
        hwmon_humidity_input,
        hwmon_humidity_label,
        hwmon_humidity_min,
        hwmon_humidity_min_hyst,
        hwmon_humidity_max,
        hwmon_humidity_max_hyst,
        hwmon_humidity_alarm,
        hwmon_humidity_fault,
        hwmon_humidity_rated_min,
        hwmon_humidity_rated_max,
        hwmon_humidity_min_alarm,
        hwmon_humidity_max_alarm,
};

If you have a preference for iio, or dislike hwmon, please just say so.

Guenter
