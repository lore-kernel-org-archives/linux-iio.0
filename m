Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717499;
	b=csY3/8QlipMBcSSRcw22tijXR0kKnHi01tpJLJwHgf5lGj0vAGrgFoLkNf/zVZjkOuB/
	 NDIaG2wxsyHJCL/H6AJZwyuEarYqwdxYaCAG7LbjYyfL9ECUzxKdfdV8kcZYoGSZscuRv
	 IjgdxRH11J/xkResTpPReELFGM/itJL95vz7JoRMZoak9q2+geec0joVzBCn6XQB/BS7d
	 ZyT2rJu07sHIgN+wiP4+ORWQu3IjiREOHdsZWS3df503blrs+vXJiSQzkkiY2tNmS/ISQ
	 XWwVXaZW20IZwetAb6O3OsfB2J2ZV7HYg8kI8/+sNWyUCjCoSkVCST/M2oEvqWnhcPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=G4gVLnPCyJ0a9z3OQIZSX5VYbHMP1fHcGuH4VHUNmUY=;
	b=He98GaNJQpBR7kk52gWBiizLXC1IaRzdfMCKTPV2NhxfZnRF+yzoNZJ5xUTMT5Bxl1ns
	 dHNnw4yWvTKAwox2fBxhmDSQe2aIltzSSTgesrlYWRhNq0fPbuVzsJBO3ukhnvKDFvIdT
	 d3bvYIgZCoBnTL0fVvzZ/1lGIdVpScdievwA0OWraeplR4h201SbRXKLS1Nj9dJchtUhP
	 pyxKxGN+Driob7Tp225FY91R3GsIeUJ588L3bqarioNh71m89IAAalxtN8atDANDQf1u8
	 iqNLOyGfBf5yNwttZmuBQjzPMpGE8lotpMCkSlwjg4/N7uEY9quV5e2BrC5wsgvJ76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cYhh/XSC";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47D9606A31D;
	Tue,  8 Dec 2026 08:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cYhh/XSC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796717497; x=1828253497;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=G4gVLnPCyJ0a9z3OQIZSX5VYbHMP1fHcGuH4VHUNmUY=;
  b=cYhh/XSC0wmsbaZsGb1fgDFx29PlxkdNPkymHOVI1IdjEwNnQ43PcHci
   98dJe82KZ+nrSQWchzFj4KMP5PHod0he4RsHPc1760ke70RUdhwn0GWyo
   kOvnaIbVFkK3K++hggf8+qbbJkhfTHGO/LpHlGroi1UgkZ846ZbtMVWuF
   itEWkLpZtfbOu4mxW3TySNe0KpcCaXAYGbDge+V2lfBMj0MGZTnC07J8B
   iJppbXfGifOVMYqh1IYlterSkWebocRU/g2j9rsZO9hHgSWeHESY/7C/k
   ci5eRuL5uJ1ibfmsfUQQgADXdNl+46epZcJdrpcQko6w4j66PQgjIoWxy
   A==;
X-CSE-ConnectionGUID: eJa0qr78S/uJuDiC54UUHA==
X-CSE-MsgGUID: xNhFcbgrSdyPbd8ejZ79Fw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5660077"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5660077"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:11:37 -0800
X-CSE-ConnectionGUID: Brh3GdRhSUCqDErfN1Pqpg==
X-CSE-MsgGUID: XgNG8MfWQzWT/FIueQBSJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15045028"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:11:33 -0800
Date: Tue, 8 Dec 2026 10:11:31 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Robert IJtsma <robertijtsma@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
Message-ID: <axe7sxWsmakxtMqg@ashevche-desk.local>
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
 <axafvRaD8vIEnxzP@ashevche-desk.local>
 <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
 <3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
 <axbbpqhi7GNlwPtV@ashevche-desk.local>
 <20261208003049.64c21036@jic23-hlaptop>
 <0be23e40-2141-41dc-99f2-53919edfc1b0@gmail.com>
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
In-Reply-To: <0be23e40-2141-41dc-99f2-53919edfc1b0@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 09:52:39AM +0200, Matti Vaittinen wrote:
> On 08/12/2026 02:30, Jonathan Cameron wrote:
> > On Mon, 7 Dec 2026 18:15:34 +0200
> > Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > > On Mon, Dec 07, 2026 at 03:32:08PM +0200, Matti Vaittinen wrote:
> > > > On 07/12/2026 15:18, Robert IJtsma wrote:
> > > > > On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:

...

> TLDR;
> - I'd like to have a comment saying why it is Ok to compensate time-change
> for light channel only.
> - I don't object the print removal. (Although, I don't advice doing it.
> Also, print is what 100% of drivers using this API do now, so why breaking
> the habit here and making this driver the odd one?)
> - I don't like the idea of adding the prints in gts.

The usual solution for core debugging is trace points. This way nobody will
complain for anything, including performance, as this won't be much reduction
on this rather low speed devices and slow paths.

-- 
With Best Regards,
Andy Shevchenko


