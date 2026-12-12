Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072282;
	b=S5JfmXIF1HPsVdHHjTjxymu40BeZLZaLTmT9j+SN/HWCnOiYKKUsHeWa86l/Yr0UXA2u
	 7+05QaFS3pRVwxUKhndcc/6EWc7Ji+gTKeMB114upgibnM6BcmEKM4dt2s3l4Mb+2FrIP
	 eN80i97/Zvf4qDX8h4PuSIjHKoL/OJt2g3qN5CyHLC9/7hZmhumTTPjevTA4xfUb7b4z0
	 7w8KVFBI5t/J8NqXKhERh79kSq6cJyW5UtDTyewrTsOGZ3r0zgfAn8k2rYXAbgRrfTQWu
	 c5aU3m4ynjlL08P6JC9C7s1Ti+G2BkS6+pPaZe1r8wxbryoinqA4HvFBh3nUGjNunsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072282;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DUccpMY9ng2lEH191oHTxUiXdpNDV8D3jlnReQqKMLk=;
	b=PRnPx0JRTnO0S3rGe11+btHeX1uA+4NIq0dxsnkOVQp36nuaZi4YQzmkYI0Lcb7XoFeA
	 /cNt8JBKnMwprwkFviHMllV9nq59YkPKQQl8OR5vTQFovXJLiL+P0kOd68s+qtqswtnIJ
	 Ft5yhjEtfxcz47mBpdwYZRXUaIb/FLwiLsx6y6/xlpWI3+XhY2UjpUnfr/G1LD0IPdofl
	 g4e28zrqgiwE96iW8gFGE+hlfjAXHpPfMnjt67ckBhPpMyCiou1xP8o1F2cHj6CyRqY0b
	 UNFNefgBzWABsoysRPKZWu3aHFJ/c+cVsoo81rV7tCxMOtO3E3D8msgy3nzGd/20p/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QxCttOwP;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1387A606A31A;
	Sat, 12 Dec 2026 10:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1387A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QxCttOwP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797072282; x=1828608282;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DUccpMY9ng2lEH191oHTxUiXdpNDV8D3jlnReQqKMLk=;
  b=QxCttOwPjSmQUk0oCMQioesrQLvd1dh5ZfgAEIeTGZN74bJYWkATiCFF
   i2v/3dtT/ec+U2StacNe+HmkccAGHUN4+C/7Xqj2CbsfJkYBOFLOQwLyl
   4P77utpUJyRKrTDlIEgRAB92SYu8NlRo7yG1VeK2G5OlRW5IAfWThFPMv
   4EmnYeKa5nYKAe0DMPaD5P8vwlQVOrBZHJkg9aw1tkqDG4kDbI+RIhZkM
   zKK1Knaa6ZPMqT63qAvYk91RnEKhLmf/BJ4+CfR/2ynoBmNTUAfmjgcfg
   gWlIZ8mZNu2qoNX8+uBNfm+MoViycQZHow6XVEYzYQ+y6d0z5mPXnz1iz
   A==;
X-CSE-ConnectionGUID: B3opDfZIRO2zg+aq1GEUCA==
X-CSE-MsgGUID: VdgCkqaRTrW2gvXbkyGbxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5956575"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5956575"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:44:41 -0800
X-CSE-ConnectionGUID: k/0AKp8fSKuiGv/KOSZyBw==
X-CSE-MsgGUID: TM6umOY6SCynJYyb6UITJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16287362"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:44:40 -0800
Date: Sat, 12 Dec 2026 12:44:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: berlin2-adc: init waitqueue before requesting
 IRQs
Message-ID: <ax0llcCZ5qPoRazn@ashevche-desk.local>
References: <20261212034811.2883448-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212034811.2883448-1-yuanfuxie@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 11:48:10AM +0800, Yuanfu Xie wrote:

Slow down! And consider to have a prior agreement on how to form the patches.
For example, all of your contributions (which are obviously AI generated) are
too verbose in the commit messages. Take your time and squeeze the commit
message(s) to the point. Try with one patch first, and *only then*, when it
will be accepted, send other patches.

-- 
With Best Regards,
Andy Shevchenko


