Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.217.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893337;
	b=ufl5yGLU4/AEshusdZuO8zY4IBiU76W8USp7Fs1A/6rCieUXo0XxPG3s2TXpYqdw4JB3
	 2XoIjboq3sRLpU8wYKCUfYAo/o7pUI3+kGJkuAiOzPKNY0VyKy5TGS38x4572zDye+sN6
	 1yuUiR1Rx3KMV/8OSIAI4KL0sFfSx3MLGPUizOp5P7rXUXgFsGbJ5Hes0BNuOwgAs4nsK
	 3vm0RwHo5ZDvFXr5tohqtnme5Uimmh0MWNwq2amsRKl4rux0G6XYVPl/9qNLSQ5sDJsjG
	 F2ct2tnC4pAvS+ofQ+PSDrujt33LWheRjx/noPatfVknLPfFAiCxfgneieAtCetFZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xPVxVFqDq8PA4kgYTAZwS0rMDxl/HUYQq8vvmtezmfc=;
	b=yEAj0KaA9MbwhThVMGUmq9nBRxom8kHM5YUCKNUflNd1B92H+sCyyxfHO8ybV+oce4Un
	 QB+rCh2/r1zxQrdgZLLvXeZtz7PUCFg6QsX9ssfeQNLVCyDirLwUKo2KeLxpm+7N9jrXL
	 4C+8l0uK5pxjlG1lOlsTPq5EJiOUSbKfOWx0z8Q02MWHI1NVnnp+K5wDm3hENwHcAsPyQ
	 79SQp5h/yTJcc0KQcpmtHKSMxqU1IZzrmMUYU8yhjRhkShmealiquGL4nVO76rrWQ3cqU
	 WSRUJkgzGzG4+p9uvirNnGadZJTR7erQ2Ba27EuvHzevNd4T54hfOe4OtqmCZMIy0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=true.cz;
	spf=pass smtp.mailfrom=true.cz;
	arc=none smtp.remote-ip=178.217.244.18
Received: from smtp-out.xnet.cz (smtp-out.xnet.cz [178.217.244.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEA1606A31A;
	Thu, 10 Dec 2026 09:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=true.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=true.cz
Received: from meh.true.cz (meh.true.cz [108.61.167.218])
	(Authenticated sender: petr@true.cz)
	by smtp-out.xnet.cz (Postfix) with ESMTPSA id 301D93124;
	Thu, 10 Dec 2026 10:02:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=true.cz; s=xnet;
	t=1796893333; bh=xPVxVFqDq8PA4kgYTAZwS0rMDxl/HUYQq8vvmtezmfc=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=KKEsQ6CBBfxZcF/zOpVoaKUQme/gx1iC4oWInRFK+Hx2q9zze7Ak9IKz8uk2ARekO
	 v79o9FJOLflSV4c6QutkSpSqsFYoSlmXszNfZT1SO6DSbWeCPuYP/C3rOMYRYootSH
	 Mh1r599D54fSe78mc4vwoywlv76FAjRow6AGCp6I=
Received: 
	by meh.true.cz (OpenSMTPD) with SMTP id 871f754c;
	Thu, 10 Dec 2026 09:44:54 +0100 (CET)
Date: Thu, 10 Dec 2026 10:02:11 +0100
From: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Petr =?utf-8?Q?=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH v2 0/2] iio: pressure: add InvenSense ICP-20100 driver
Message-ID: <axpqk19YkqpbsWm-@meh.true.cz>
Reply-To: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261210082543.654036-1-ynezz@true.cz>
 <fcfb726d-c1ab-4436-af66-8d1803e5daa2@kernel.org>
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
In-Reply-To: <fcfb726d-c1ab-4436-af66-8d1803e5daa2@kernel.org>

Joshua Crofts <crofts@kernel.org> [2026-12-10 09:45:01]:

Hi,

> Please don't send a new version as a reply to a previous version, it
> can break tooling like b4.

ok, sorry about that, I'm an occasional contributor so my tooling is a bit
rusty. I will use b4 from now on.

Cheers,

Petr
