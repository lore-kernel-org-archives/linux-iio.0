Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445513;
	b=WphQq+Ut2jTtP+B638hfXZlm1N0X6YPldnhrCdJPQ+spe4inhLUS6N1ln1JH+K/T2Jw6
	 vESdA3L2l8uZ05zmI4joQ5+6dav/03YqnnZRm8p6zPe5pT2eMawEqok7RrZomUvZGWlvJ
	 6PP3YRHroq42ucjcDZEkbvZhgheEMvrnNEm0uEuzqPZnez3D3zi1m39bU58Ghc6+YXR9X
	 yXwe0P7BLmfKXIFlOce4RHl7o8GNwRd5awbzEH3pT04AmAj/jApJ3OVjS74itPpimOgFP
	 9YuzsX7hr7WtH0IUntGni1yKcSUkwR4yPK650EB1YumIAaul50pHHVPfdRJb7v9Ttbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=NXvZq5DNG7glcgQUF5DRVn5Xesgqrx/UCbKnDB7gM1A=;
	b=p39F2uniqjnfhhLfVr1Xf3I7UQapH++OVts1MpWD5vU+3HltaVbtRx9dk1IfO80YvDb2
	 6cb90f1EmpvBOB1SsDrIiGSlyfVmgEVikvSUTyYlQ6ZghHAwMsNA2Oi1tMPlMjVy/Az+1
	 g2KOfSv8tvpOQuftq2C++fhMMssCUUGmbdR+1en8FovL6X3ZiUwtvxafLTfXe+dgg5cF9
	 tXwE+z3YcUMGOCjSfYFkL44BIdWygkv/cvUc0NRVn9fFiwQiF67U23gU6jpInj42cITr3
	 M3fh79ptu6su/YoHQiVGZcDZHnsfjNyEyjuOaqy6f83bm7XlYCV/9YoycUNMnD51rNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OyBJZXpH;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D8E606A322
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 18:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OyBJZXpH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797445513; x=1828981513;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NXvZq5DNG7glcgQUF5DRVn5Xesgqrx/UCbKnDB7gM1A=;
  b=OyBJZXpHx/uuoajMYwvYpH4XVGG9b46/xhonJnUj/YtmvVc6yWKKp3fm
   cc7hz0mQ/29B/H/mazVUBclusKCUpI3l/DMrw8/hrqjYsOTXEl6L7Nd3W
   rYdnu9WPjtpzLbdcZ9pxbccZ93paAWIiffZNIveVppiB1VOn8Kh8lusnt
   kUZE4sMDR8kiQCkC1CaDMFaHmPO9J/pjRHfpexQezj/C3kcuoE7ZsNSbh
   YcqNc9B5k7fAGCNuaDfwNcowHEH3J9ywvvjoLxEOQ0jRgVaG7IYE+Ec2r
   ia5H/yOzynCyFKPa729LAELOPhsibZeTEBZWifPHywXrkh9qj6CJsw1Ra
   w==;
X-CSE-ConnectionGUID: PQyk1d35S22W6djYdIi08g==
X-CSE-MsgGUID: nBO54DAcQZm9NcH6WTX9qQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6421003"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6421003"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:25:12 -0800
X-CSE-ConnectionGUID: h/q5vNThRPSWe2BFsMz9Lw==
X-CSE-MsgGUID: 1gEOjyRDSy2qLcMx7d4GWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17663148"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:25:10 -0800
Date: Wed, 16 Dec 2026 20:25:07 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Marius Cristea <marius.cristea@microchip.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: mcp3564: Set .have_vref to true for mcp3461r
Message-ID: <ayLXg_yfzgJvTCni@ashevche-desk.local>
References: <20261216170337.202936-1-vaibhav.chahar26@gmail.com>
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
In-Reply-To: <20261216170337.202936-1-vaibhav.chahar26@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 10:33:37PM +0530, Vaibhav Chahar wrote:
> In mcp3564_chip_infos_tbl[] for mcp3461r value of .have_vref
> is set to false whereas all *r variants of the chip include
> an internal 2.4V reference and have .have_vref set to true.
> 
> For known chips adc->have_vref is set directly from
> MCP3564_RESERVED_C_REG. However in case of unknown chip found
> err = true and mcp3564_config() falls to err branch and sets
> adc->have_vref to adc->chip_info->have_vref, causing probe to
> fail with -ENODEV ("Unknown Vref") when using internal
> reference.
> 
> Correctly set .have_vref to true in mcp3564_chip_infos_tbl[]
> for mcp3461r.
> 
> Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")

You can't fix something related to HW without at least reading the datasheet(s)
which you didn't. Better to test on real HW.

NAK (even if it is correct, which has to be proven first).

-- 
With Best Regards,
Andy Shevchenko


