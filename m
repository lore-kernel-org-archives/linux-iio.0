Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759458;
	b=1S+udS4cSpE50sMc29ITGrAUV/L79io5PLyx8Z898piKFAWxVDCWgVPwL2tDuEkK70Cd
	 G083tSjKSLAW2i3SkuO6cCL3yu0fninHA8uKfAK4CH/6FAGcNcNhpds/58EdD4CjE0ttQ
	 dY+3lFCy+x4+GG1efqkUPO+oPQ2lYuffARWwBvzHpK7jLgz3nQUYgcTZP29wQkSxKbztV
	 ulg1LQfCdezprKhXCpb7nblkiCMEaaSkTdjs1E0VBWvuNUCl/B2gRmbfnKaguxatrgTXr
	 r0AVWcSZOxmGPtHNTfXs4NJYtOfXVKbRfV0Ykc5LgpBXokIq2xXpRdvIlWJzmyPW2ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759458;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Q3D5Ar6cYKiZ9dXfEG+awOp8i6wqnb7x6Ac45codRZc=;
	b=5aX7EC++0My9DJkFI/1qYE7lCF8rig+0fehCT6dtA5zC3OxDZaWz1gVpv6U9uiTe62+B
	 JNxMptMtgiCpnUT2DpnqPxK1k+L87S8ZDiKAihBs6Mv5UIeWRcfJbSRdSV6fQtz+sdyJy
	 HgwlCC3UxD+b79ta3eKSnOJSfF0WftOMJPZP/Yx6L3vpZId2PFxPnx6due++zWdleUtVw
	 xfZl//wdLdMu9IsGobx9gbB6GYrHuZB+B+Q6qGSTFNFcHlqWidcrSof2lkaBDAPwYAjj9
	 4qJMaJQ/LBZ+nvZs4LLO8vm0Ghl04/FZWYY1B4O+Ewg1VBPMtP6XkR0rWYX9f0wkqHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J34xdD4P;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C9E606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 09:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J34xdD4P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797759456; x=1829295456;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Q3D5Ar6cYKiZ9dXfEG+awOp8i6wqnb7x6Ac45codRZc=;
  b=J34xdD4PIUxiigp1Ys4oaNwvBTSIObYKyg4E1bT+rGFK62CtbVwn5cdd
   TplSwSVeY7GyRLNdSKggso7biNPZjEISWU7Mezw2XT1TFiZe1HEO76QP7
   wDlZhLkhhOAQS+0QJEybbWaBH9Hp+p+TePqEzZL9yaYCp4r2Ii/+FBlQc
   2GDtWjQDN++fqvFYH2nBXerLIfp25amd+z3VugCMunjJIZkURFiT5wrOC
   wB1aVhZmYtCQtmGZjS0wor0Jll9+UzY4BJ8GXiL4dk5vWZ2MIynLW8F47
   rMeBe/igtePVvy0Zrrg5Irmlx/E3NUc/bbwZHo1dkJiEs2Szfd/pHhyEC
   A==;
X-CSE-ConnectionGUID: pC7S5DcbTsSJP0NvoVaqOg==
X-CSE-MsgGUID: N0Ep+tU4SpmRZWUY4wYrCw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6788696"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6788696"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 01:37:36 -0800
X-CSE-ConnectionGUID: L0V7n04SS2GbfewBoxXZsA==
X-CSE-MsgGUID: U+Oec7bBS7Ce/9EN9tmawg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18215557"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 01:37:34 -0800
Date: Sun, 20 Dec 2026 11:37:31 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, andy@kernel.org, josua@solid-run.com,
	architanant5@gmail.com
Subject: Re: [PATCH v2 0/2] iio: adc: ti-ads1015: Add TLA2021 support
Message-ID: <ayeh23Nsh3hJMQHf@ashevche-desk.local>
References: <20261219073839.8387-1-me@jakkapong.dev>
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
In-Reply-To: <20261219073839.8387-1-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 02:38:37PM +0700, Jakkapong Saksrisuwan wrote:
> ti,tla2021 is in the ti,ads1015 binding and used by cn9132-clearfog.dts,
> but the driver does not know it, so the ADC is never probed.
> 
> The TLA2021 has a single channel and a fixed full-scale range. Patch 1
> makes the driver use the chip's channel count and patch 2 adds the chip.
> 
> Build-tested only; not tested on hardware.
> 
> Archit Anant's ti-ads1015 cleanup series (v7) overlaps in one place, the
> "ti,gain" check in patch 2. The conflict is trivial and I can rebase if
> that series goes in first.

Now both LGTM,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


