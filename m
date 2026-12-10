Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912608;
	b=dYkSwmDxfZWYNuUw2uyz0ozn5OjQPGtxO6eqH2UyFxQ4OBSSITYUTy10+OmQXylkpgK1
	 6RZGeNhITGCsTs18EJpHHFua4Xm657ezhoPYLOUUTD0+n8QgnxomLZPPXmaWUN9EDJayi
	 sd+5PQ1W+LhSv45Z04iLFuZ1vFY2slBGhHgYuxd30phVaizcv3OVBb6G8JVRDDwdrvT8/
	 2PocFtrxd/er8+bKu1XoBt33+aCEsTx3hUJmotO5Ny/+Mxgg7pBngtTcwQhuSGfz5yvg7
	 fjzdFqUhm8Vari0lls8nowCcBmDrAd1yb86R5zyzdwBrKgEFN9hmE+3daMYjlALitxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912608;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=purPgv+pE9HIju2M1VS1gRkF6tmew0G9eBo9dvGwTdM=;
	b=eJZL8PEM5JbW4sOQfru3+3TS29HoZ7RpiZpDqxfHXN2SdqN3RmXsHSeg8J6+zbfDauXo
	 mIrZxY4IG5Xn0Y/GNc7h9hbw8H3iJLlTjp69o7Z0x/zP2qnnxLAZWAHMiKYPhepeFaOOo
	 IhXKf6fg8J7ul4giVPZyLfZyat0uvcgxK9VzIo3MjzEm6Bq/GE3L3IFU3CmeyHnh3w1Yw
	 tTe98kLdy8u0h+hmKSjzlXcvtwlyTf9g46aXsbY8bI1OuOHp9JfqbxuGanJwGT4HFdzWM
	 L0mIUh4IYsTdvmwLj+pHFukOU855JEGNClWSfRlQ8hmGQ05KOOxlRMkrw3+2Rd0EDGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPIRYRh+;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A70B606A31A;
	Thu, 10 Dec 2026 14:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A70B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jPIRYRh+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796912609; x=1828448609;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=purPgv+pE9HIju2M1VS1gRkF6tmew0G9eBo9dvGwTdM=;
  b=jPIRYRh+F189Q+v5JXAHlj3MqPSOSSmYBh56hrJluNSRLOkaWFvEdlYr
   wuXeGZi7a7SVz/aSNGqlORsp93knfugGxq8bEn5e44+b2hO0Jbk48Zzez
   Ff3D5IqzV3wf1Da00Xwjf9VEksrGMZr70pDNfwq8QN42JoWjXC/FY8cZt
   hdrSY3inX4kpkuptuQMI2gyfH2FF2fTXK4LxoxewOuCUOlYmpuWVFLYT4
   HFzPBtNORw0XMaqZM3SSKKt2hfF83cuebJZokWSS9HoxTo+cLVoUHt9+t
   Ltd5sDtmOq5mu0xes3OpB3FExiv7/F7XCuMM8iprEX8JXeW/q4eGT1AE8
   w==;
X-CSE-ConnectionGUID: h/nPN+8KTlGqCJ0Wh3FTNw==
X-CSE-MsgGUID: PEkmjhEUS0qIEgnHCPczgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5786131"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5786131"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:23:25 -0800
X-CSE-ConnectionGUID: HcfGVAlsSZisQwnCNME4Zg==
X-CSE-MsgGUID: OAMPCeOjQJ23yfzE35tGNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15751882"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:23:19 -0800
Date: Thu, 10 Dec 2026 16:23:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: robertijtsma@gmail.com, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
Message-ID: <axq11SOqqREUsyc0@ashevche-desk.local>
References: <20261209-iio-tcs3430-v7-0-f38e5faac109@gmail.com>
 <20261209-iio-tcs3430-v7-2-f38e5faac109@gmail.com>
 <328308de-a7f8-41db-8d02-ecaf137c5633@gmail.com>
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
In-Reply-To: <328308de-a7f8-41db-8d02-ecaf137c5633@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 08:40:30AM +0200, Matti Vaittinen wrote:
> On 09/12/2026 20:52, Robert Ijtsma via B4 Relay wrote:

...

> > +
> > +#define TCS3430_REG_ENABLE		0x80
> > +#define   TCS3430_ENABLE_PON		BIT(0)
> > +#define   TCS3430_ENABLE_AEN		BIT(1)
> 
> By the way, I forgot to say that I don't think I have seen this kind of
> indenting the masks related to a register before. I've often thought what
> would be a good way to denote which defines are related to a given register.
> Nice! I like this!

Some driver do this. And note, I even do *not* complain!

-- 
With Best Regards,
Andy Shevchenko


