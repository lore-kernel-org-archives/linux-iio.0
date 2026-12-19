Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688261;
	b=QRBJxIp36jBVnwr/uXw2btEygSZYRI4kdalo4MoMp9uKkGLcLkbgSI5SUkdjowEUSfGY
	 myeukTT+VaHpxUWyFs58oAUdTA4mEwepfCwKVZfNkxrdSDmWQ+4NTl3kp90gIXTrqTe+a
	 apEEFTPjrU68dg/38MxQrJ7wXLTsbW1TTFCMMALbk1qFdg6kboDBp4YLY+tJ56V/OBbSQ
	 G+rxQpQ0w47FEMX93x4QUKY/2A220kCtogSCDk2X7JHlnxU6Ga1/63XM6NwQaBxB5QdoN
	 4Ok03g0MZaN172RaoDUKFOGEljLP54FdxDefAQqPQnJ33oBaIzfszyS8+bmJx1E4jAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688261;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=amcnZ0+Oar9AsIZH3rY0IyCy1dTO9Ef7ODRnyx2INto=;
	b=bMA28vZChXehbUG5p866V/pCJMsdOFTAGkUdCLfJFsLLJVx9Sj3pngRl/A7kBnZ7Shpn
	 yfeil3G9b1Ff0RbKD/YQvxqqY0XN+KLnElERhVNZcxKVsrYVBNyRth0+H4wkSLCYs/olr
	 /iEKo9ng1Wd1ZAbaGUYh8U5zKD43VxTMapaJtwYRVpsoGQl9w5g+LO8R1VRKZB5mFyekr
	 7/V1J8mJQS7xULijPt38lOEyL7DXPjdKTqSeTGkHxN+t+UxVuMPP2JeFpbkhZZwsHdstP
	 keIIkgMmKHwdN6n6HIdT2SdbxMcngnHJGGyRgGHYQEs5bcwo2p18dUsYgjgjJyUC3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5E8hmQKG;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E8B606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 13:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E8B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5E8hmQKG
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id efzfxCJ0LV16IeupqxRbgy; Sat, 19 Dec 2026 13:50:54 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id euppxJHkHqJ31eupqxWm1R; Sat, 19 Dec 2026 13:50:54 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b268bbe
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=JAwIWeak4pKq0hK733cA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=amcnZ0+Oar9AsIZH3rY0IyCy1dTO9Ef7ODRnyx2INto=; b=5E8hmQKGfu80
	ehbvfYtCww0RIO1sF6yMdOMiSe355lYTN9dL9WnYk96gPSZIPb+EWe2d+gtvKsMskMIGoLYaRiPhN
	ewHl0B32pPJnvkIGVebdiqBxyTvdMzz7U1rCMpcgIw0lAd9guISFQ3WmoPy1bSqePQY/ZP3a//pHK
	un6G31P/bQXn+tHHc73ve32Vohz5EE3/GxJtD9B9RBVSN+ut51npqG9df6wN2C340Lf9y2YHTcs08
	294wbGmm037wvEV4RFHy5ffpkFM27h2qhEo28T4XtvRN8AnwnOEMTIayUHe8wmL9jGhTvhOWZery2
	La48IiaegsncpIQPMCnSDw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33282)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeupp-00000001XAS-2c3S;
	Sat, 19 Dec 2026 19:20:53 +0530
Message-ID: <bc530365-7e4a-4906-8774-87d4cb1ddc44@roeck-us.net>
Date: Sat, 19 Dec 2026 05:50:52 -0800
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC/RFT PATCH 0/3] hwmon: (core) Add IIO subsystem registration
 support (HWMON_C_REGISTER_IIO)
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: linux-hwmon@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
 Andreas Kemnade <andreas@kemnade.info>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218184630.3957362-1-linux@roeck-us.net>
 <20261219101114.407717-1-pmazzini@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261219101114.407717-1-pmazzini@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeupp-00000001XAS-2c3S
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:33282
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEnAZkPToQfgyqAScc7aC7UdHjlKR1hYVQqfI9QpYZ/xr7tLZ+Q5l3yARLiuko503hAM3pRwLcEuK9VPnA6d9rdRg7A//ipB7AwnF4KK3rdN0TAe1Tcs
 zyWRgYzmWpo7BIR7GUbYbjszn1fASLGUMKImPpJ/Pb/RJXZ/ycnLPMTwgeoZKQRt4g94RVoEyuUqAbpcWBQ6/ZyrgRN667Uh2m+Jx8SV48g5PJn8j1nDWKzP

Hi Pablo,

On 12/19/26 02:11, Pablo Mazzini wrote:
> Hi Guenter,
> 
> On Fri, Dec 18, 2026 at 10:46:27AM -0800, Guenter Roeck wrote:
>> The hardware monitoring core supports HWMON_C_REGISTER_TZ to allow drivers
>> using the with-info API to automatically register temperature sensors with
>> the thermal subsystem. This series adds the analogous HWMON_C_REGISTER_IIO
>> flag so hardware monitoring drivers can automatically register supported
>> sensors with the Industrial I/O (IIO) subsystem.
> 
> Sorry, I am late to the party. I have a draft of HWMON_C_REGISTER_IIO
> and was waiting for the SY7636A series to land before sending it.
> 
> It is much smaller (about 100 lines): it only registers the polled
> inputs (temperature, voltage, current, humidity) as processed IIO
> channels. I tested it on a PocketBook (Allwinner B288), where the e-ink
> display driver reads the SY7636A panel temperature through
> io-channels = <&pmic> before each update. That is all my use case
> needs.
> 
Maybe that is all that is needed, and we should go along that route.
Open question is how to detect the need - I like the idea of using a
devicetree property, because that would make it independent of driver
changes. Also, question is if this should be an auxiliary driver
residing in drivers/iio (to ease the dependencies and support the
functionality even if HWMON=y and IIO=m).

> I am happy to post it if it is useful, or to test your next version on
> the same hardware.

Maybe post your version as well as simpler starting point. Better than
my 1,600 LOC version, and we could always extend it if needed.

Thanks,
Guenter

> 
> Thanks,
> Pablo

