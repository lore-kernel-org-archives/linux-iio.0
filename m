Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406293;
	b=cqZCbfR00iB63KUFSBpH4Po172RXhPsdzoFnmuNtnt1My4QspDpgV2uqgjeatfXDLhMy
	 R4sKMHmEdS4njJtzUedKTj2yvu5Sy4hBipAqdRBJbo32Ozqnv0fSQPxoDydAP8Qwfm46w
	 /Mb5RvQyoIfv3uw6zrTFEG4aTeEEKP79vOUcri+qiVMHKqCtuFqJqbwD5g2c0NgbbieaC
	 rgW1bnyShQe21W8UoAhWmXZpMsi/7r8x9GYLC8+ku8aiN0lgjl2FYUErz2QxkRGHmqKNg
	 jjDobyp8loQd4cADi7n2uhQRYkwBfcXV69aoXfcm8HPs/FSTTWnxKq68hnKMCuc+6iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406293;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=x4IF3hndcxxZTDxYZmm75ZojuQbF/wrnWSRLreItXvk=;
	b=zoyjUeQwM8Re1Bp6CrSvB6auQ3TN13UcYo0TszbvMyBgoTX5YoIaceJfOnCAbo67LsKL
	 UyYOkkt94aCz7mFBazRdCCso94BTxAbNrFUQ1xY81pADEa7lbzwktdfQtBdDOkvEYIUfc
	 rMWkFTWnP03+t92f/2zGI1H0pfKoOOi2uA+6UpJMQ+NmPMPhWr6eMjAWHxAPHbtt2Xc5d
	 OMjmk4cwrKxA5Ky11Xo8LbIXs/QJcO8Z2j+g52Mf8RaPwSMLXToKCIvzOrCesuahXcgr2
	 mKmdhyv/pNRnJvoAULQr9k78+xj4A+0kPo0x251PSVUg7umdbfZgeRfpGYC4XXaWKkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MShSY7Ij;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F50D606A322;
	Fri,  4 Dec 2026 17:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F50D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MShSY7Ij
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796406292; x=1827942292;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=x4IF3hndcxxZTDxYZmm75ZojuQbF/wrnWSRLreItXvk=;
  b=MShSY7IjbfwBcYYRRt5uCEqj9043ld06uFjq7PtGLzVbWcBh0zCZ7P8w
   StyRak3HypJcy8AuVfLgIxYbIW8wANBbmO8fc/Akii0kIR8RElRbAZOR5
   LhXeUj/ORTSsU5WZ1O4tSN7x09SP6JecU3bC8w7X0JdNL3nRLLdEYCIvC
   i235DoeX7TxBDTZ8M0TNk5bnqWGeoIFLHw5tAAbo7gn3pgF+oaq/ryXqn
   oANNpBqHWrBcxN90DhPqSkxA27HKwK0YZf16aj8xSLxxgJQ3Y+fZ3avAT
   QIXP/VI+K+kNnBwgIockSB1891r4nYPURsN5zkcLRZiQRXYUNalq9O6kM
   Q==;
X-CSE-ConnectionGUID: bMYABRjbRMGV75weY2m3Lg==
X-CSE-MsgGUID: TJ/JXo3ySuifNK7zXeq9cA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5406009"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5406009"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:44:52 -0800
X-CSE-ConnectionGUID: lBaQvb5USTqnYpTvgV15Ng==
X-CSE-MsgGUID: tiaZd//YRbyDEiF3P6j3Iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14036173"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:44:50 -0800
Date: Fri, 4 Dec 2026 19:44:47 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Yasin Lee <yasin.lee.x@gmail.com>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/6] iio: proximity: hx9023s: use plain division in
 get_samp_freq
Message-ID: <axL8D9-iW96iQIer@ashevche-desk.local>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
 <20261204162808.923774-7-kapoorarnav43@gmail.com>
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
In-Reply-To: <20261204162808.923774-7-kapoorarnav43@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 09:58:03PM +0530, Arnav Kapoor wrote:
> hx9023s_get_samp_freq() computes the fractional part of the sampling
> frequency with div_u64(), but nothing here needs 64 bits: KILO % odr
> is at most 1000, so the dividend is at most 10^9 and fits in an
> unsigned long on 32-bit as well. Use a plain division, and drop the
> linux/math64.h include, which has no other user left after the
> previous patches.
> 
> No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


