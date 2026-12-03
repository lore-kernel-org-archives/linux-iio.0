Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293767;
	b=yTUVj35TSP2o5WZXivUVA8AToKVruiCq7PHxL2j/pkt0KipwUBV+XO5jhf7oS/9cGH9e
	 AOrbSLw0f8Y6V/M4ZOjgi9ZjkBahLD0WFar1PnLseOjgizee2bB+9lRLegqBRbHMk3O7/
	 pmPfUkBriJ7iH49jDke04j5mbS4I9SAaQj/EEu1gGyeCvWHM/y/wR4i96dWImpkaNbK1h
	 56QHOYA5PRLkLFv5T007snAtSda0OiqEgxCtXSQeeeilYQnUPAMP160wVLCyI4IfhZlfx
	 GFA821msxnAFHNGQj1OBGyV8IN4uT9biTOo7j+fryf8vcd+f2WXcf9gHgRizSbMI4Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293767;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8oMQD+V5WiFWSZWSCeE5ITbZvFMnF9XGusQVI42+bIU=;
	b=DP5qerBh0ToIGkAKGktfXte7gVEJol+dzFCKKRv5hEhhNVT9+ljRpMuGntDQDHTUsrlh
	 I/xJCTXfSjASSjl7yNFuwkIXuCD6N8eS5gOyZwlL7EkGyrURaRAtf/0lZf5nTkQyeRy2h
	 OIuBp55DmdeM3/GDUCUPATSzbvMXjlASALEBfxsGT+wfe+S6OyYRCv/wpiYJWeMSJ4LJX
	 Mei6dtbgChRL6Ln5pBJUIupCkcrTeEyFjK/lnBHzZLmhvfcbyluNxMGzdz4WWQce7ubmP
	 q90naDhSmiFQMnS7kGQ3xZWk75sjrjs5xoUFlC3CsNG4YpPuJnrvxsc1GliisgBIFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdTmM0tC;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80698606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 10:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80698606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdTmM0tC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796293767; x=1827829767;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8oMQD+V5WiFWSZWSCeE5ITbZvFMnF9XGusQVI42+bIU=;
  b=FdTmM0tCMs/qgRRagAitUxuuKlNEnPcytt0kDMMwFElGvU1DyE45EfOz
   ogPSCdNdCryM67tLrrts+WsBwtyIMJWQ6abAbEo7d1AhHx0iZqU6j6Zi3
   FOjpx7qqaeCaChWc5eMC30NLQ0vnmhFRlIyYP5Ff+oIf9t+r6THCxn9l1
   uaceMmQ5vf9MGQOpEtZ/J09euEyoc0OgfYfEiGWtkLAKmXbUMsRGd5oog
   YbXfLjC2JEXjPOkNqrTShy2AVpDEFE7nDh3RwHV0aUP+3GXsndNDP4M7O
   Qbpy6XfguOyPzC4VtE6ro5x5ww9EmmXZimOSvjZDxzQ7O5W/C+/tN1XOG
   Q==;
X-CSE-ConnectionGUID: jqP6DY3cQ4uqsGY2X8wiVg==
X-CSE-MsgGUID: VGZApJAPROWZH/8yuVMtUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5327889"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5327889"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:29:27 -0800
X-CSE-ConnectionGUID: zUR2m1h4SLG+3ISLawc21Q==
X-CSE-MsgGUID: A18OC3OpSzOU9j/06Lj3Sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15750608"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:29:25 -0800
Date: Thu, 3 Dec 2026 12:29:22 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v2 0/3] iio: Unify __packed use and fix a hidden
 regression
Message-ID: <axFEgkvmvUnJo1-k@ashevche-desk.local>
References: <20261130170400.3629799-1-andriy.shevchenko@linux.intel.com>
 <20261130232324.2cee7809@jic23-hlaptop>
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
In-Reply-To: <20261130232324.2cee7809@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 11:23:24PM +0000, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 18:01:10 +0100
> Andy Shevchenko <andriy.shevchenko@linux.intel.com> wrote:

> > While checking the Sparse errors on IIO subsystem
> > (to make it sparse-error-free) I noticed a one issue
> > in ssp_sensors driver which appears to be a regression
> > that is fixed in patch 1. Patches 2 and 3 to unify the
> > style of __packed use over IIO subsystem.
> Applied patch 1 to the fixes-togreg branch of iio.git and
> 2-3 to the testing branch of iio.git.
> 
> Patches 2 and 3 actually so closely matched patches from
> Adi Nata earlier in the year that b4 picked up tags given for those.
> They didn't merge due to some minor comments and process issues.

Ah, interesting, never thought that there were already attempts to address
this.

> I didn't carry the tags for these as the source was not
> a conventional one.

Fine by me, thanks!

-- 
With Best Regards,
Andy Shevchenko


