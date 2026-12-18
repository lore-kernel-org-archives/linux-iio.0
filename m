Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612595;
	b=UJk3pDPeWU0GM+RIXRDlvDKCNsFccx038HRoCtHVPNKxRojpYqOZyHsx2udlgpsRelZA
	 61GlNz48n2pxZoSWf2HkNJSn+BAKqbbnXRTpmf4nc0sXnJ/873hbOAiZzJAjXUmjbfWbs
	 Yv7/+yXLKBqUUclMotzmNnGV+HiaE9DLQ9FtQtZ2u/drdE/1mGyUraFyf6WMs+LknVXjK
	 Vuf6zcIxZL7YAV1hoSRls+QWvhHFsjMU+h3cXzFWUzRGhqRQq7ARBrxyBewsWkFXwVp1f
	 MXtO5y9ZXohM/oHHjRgBIlUg4ppQb/ojys0+trA1+ddiHoLzJZ+ohx6lS/NdaZygvEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612595;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=PF2wsw8kfE2Jh0fTSuZMn9rslOIU5N3yMxYs/Au0V4g=;
	b=UnhqofRhtrWol3JSPHwLz/cWbcsT/GsF01Ch48D202CW6AMGwptoU7gadwxcbz+SS6WM
	 XFT2//q+wTc1ijcRehe7xaP8tDJpjFxLI7jsniIG+ilhkK/nGB4SH31g7Qae4RfCNzE0e
	 9M4yreW7/MRpNJtBYvQyQ6/FeeaYjJVut0FQ/99+yaUHa/JYr2tFRUIEZ3wc053Jvn+xC
	 pQoPS5uGZbYiYgA1O2WoL77JQblAxI+b/XiPX8dmfc939BlfX6WxmSstFnuS9hrazvsBP
	 PBo/p2Hgo1F03d7Q5wtOMuIYE9wlo2qBVWVT1H7aUtqqIvW4dXuNZBaqCtt7Tk5XPsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="IrvNc/xg";
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722F9606A680
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 16:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722F9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=IrvNc/xg
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id eaNIxAcfF4vCDeb9VxhIL3; Fri, 18 Dec 2026 16:49:53 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eb9UxmvbixnYNeb9VxN9zH; Fri, 18 Dec 2026 16:49:53 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b256431
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=z4Ol0WpqZPffjaY-HsUA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=PF2wsw8kfE2Jh0fTSuZMn9rslOIU5N3yMxYs/Au0V4g=; b=IrvNc/xgR/cX
	R5Ok2wNr0b8MReuQixQ7zfhmPB8lhphjpTcq/opbwc16LLc3/Oo7wnI1E3i7zeUsMxivsPJ5gPBJX
	emEelwgfzFuw1iaYNmigp5epJ+8Ohf2+4Wzc3/EwRvqZlVxFz9fxA70QZNTco320fzSLgA7S8qC7W
	jvBzvamO2lRRfgqyYibJ/MklmC7Fak8ffe2rsF9fiROJYqg4JFVGqULGR9ZE5TKBJrTaRc2dN5ut1
	+txiT28chq+S3PBBcx1/XRjQS2n35/6hFNMeI2Nj7hO4rpUngSjpBjRSd4rDWrV2PMC8NpBK5UzLv
	L8yrtYeP6khtFPmFFBDzSw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33924)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeb9U-00000000ifD-21fJ;
	Fri, 18 Dec 2026 22:19:52 +0530
Message-ID: <987186c4-3781-46c3-aa83-8b382183f90c@roeck-us.net>
Date: Fri, 18 Dec 2026 08:49:50 -0800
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
Subject: Re: [PATCH 0/2] hwmon: consumer interface
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers <michielvanbeers@gmail.com>,
 Pablo Mazzini <pmazzini@gmail.com>, hrdl <git@hrdl.eu>, antoine@ayakael.net,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
 Jonathan Cameron <jic23@kernel.org>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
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
X-Exim-ID: 1xeb9U-00000000ifD-21fJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:33924
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 7
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEPhx8/Qji5NmxD4o3C4Uc12MPIQrmAaFUZdMrCQu8r2xMOYHtWkeLAH1nkyowfsoC6zTGa4PLv7a4Dyg7XTHREakeQQp9m56YcVQJi6yJUBD5TWgSOa
 w4DBlvsiRMtFfGlAgW49KUuuoTuJXzz/owlUqjBgY+QpM0U4bjgyLKCQwxtZKGBNNT5jTr2b0LSjpti6ZHEdtJU2VH0uW624OuQ8S1ropA+jObELn7Jzsp2+

Hi Andreas,

On 12/18/26 07:04, Andreas Kemnade wrote:
> A bunch of patches pops up these days regarding EPD PMICs. These chips
> usually also provide temperature information to tune the refresh of
> EPDs.
> Provide an interface to hwmon now, so everyone can build upon that.
> That prevents people from creating iio duplicates or thermal zone wraps
> like described in Documentation/devicetree/bindings/display/repaper.txt
> To be useful this needs of course #hwmon-sensor-cells added at several
> places.

I keep thinking about this. I suspect it won't solve the problem that some
people just prefer IIO. Those people will come up with other reasons to
implement IIO drivers. I tried myself with a random driver, just asking an
AI agent to give me reasons for implementing an IIO driver instead or in
addition to a hwmon driver, and it gave me lots of compelling sounding
arguments.

I wonder it a better approach might be to finally implement a hwmon->iio bridge,
similar to HWMON_C_REGISTER_TZ (i.e., add HWMON_C_REGISTER_IIO and, if provided,
register the driver with the IIO subsystem). I never found the time to do that,
but now it should be quite straightforward to implement (or, rather, ask some
AI agent to do the work). Drivers with HWMON_C_REGISTER_IIO set could then simply
access the data provided by the driver through the existing IIO in-kernel API.

Would that work for your use case ?

Copying the IIO subsystem mailing list and maintainer for thoughts/input.

Thanks,
Guenter

