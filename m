Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403270;
	b=0+/R4JxT0EDXikJPUWUok3ffkWd+5cGwK2yVD2x8fixKY70KpjvDiV6WoM1+1lGw36Hb
	 2b0oRlnYMWs2NTSt9dpFJrRK5h2MCCjDvvmirI4iLk33cMraPjNnIUfn2DfrOEo7sF2NJ
	 Jjf+aK7iTj5u6Ys9bj/EyVbGKrpofjdRLhp3r3O2zm3UXbE+CaTM5ULJgVw5U3aYSaAh7
	 GOG58xcQ6t5hQOGekc/v+kQhEGfmUn6yeyeg+u81kPsqx++ydzOqVpMqPxLPxCmlzRA82
	 T+r2LhYwPVSXReF0gzrYlXqFp/mVeRwtZiGmhh/Diq6qzgQZeN6nlR4a8iaCeaAOriw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403270;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=f7c9DkbjIIutjjYyZu/fPPlnIqF8uoXP97P/zLulmTk=;
	b=0Cq9ROuUZKf9fIybIKWCyt5bC/NmYH9c/zNQ0FA+HaGLIEjK1kf6JpzMclDRAeNSAEqW
	 Obxtwy6Pb1as0oO/rLGVVJM57BToMS/Lr39QYoMRi/ph03CWdc59jFo6x41dyqAMxtc2o
	 dpxqiDdlVI5q3IiPoB7T8vogG2IVSbrv25z3tVeqIKqnJHndXDog/LLFpWoGwhWPotI3M
	 5+P3Sv14cdjMRgptw3GZ4FPaMWhNYFEp9+Rn9T6gPhH84FYL+ILas+8BlyNUKMl/HhyIE
	 G4ShoQx5xbHwISuADKmYA3zES42P6zt3JeYyuCay98YUbWJrUDE0WDR5pymrglFyO9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLHZ1QqZ;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4CA606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4CA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLHZ1QqZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796403270; x=1827939270;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=f7c9DkbjIIutjjYyZu/fPPlnIqF8uoXP97P/zLulmTk=;
  b=WLHZ1QqZS6EtZIwdpcb4dJjrD11eGRIx1kNYPxhUfj31lYOM839jTFD6
   t8H1f4Ji/p3CwjxqMAs+aJhjqK3PkvatJ0L5yl8H6DGZQgX7BLDG+WCR3
   igrdHtUPo/qfLvoiSamEot9NBQC9JG18Hvmk8kdBsvz2kmsnp2MO55KeU
   T20y4E68VPNhi6CdAWv7y6kmi7EzElF3lisFKbgQBbOvqnEPY49kdnJHU
   F5LVWb9/H9+zm6qRxIceE3oNoAhteD7SVutY6JRXX/cTv9Xd7lXdHcddS
   bKevGCf3Xku1gbdaAJ9w6fH//FLfkYNWnu+bnCabUOTu9jGroBd+TX9UP
   A==;
X-CSE-ConnectionGUID: xZwhZto/SxuvqDJj+OdxSg==
X-CSE-MsgGUID: AI2y0YCtQpmhwXbDBonbxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5275675"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5275675"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:54:30 -0800
X-CSE-ConnectionGUID: e2ERfmXMSXGCC8EmSQ30zA==
X-CSE-MsgGUID: PB6l4wdIToCd2MjlhbR7ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15766699"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:54:28 -0800
Date: Fri, 4 Dec 2026 18:54:25 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, rayyan@ansari.sh, crofts@kernel.org,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: accel: kxcjk-1013: Add support for KX022-1020
Message-ID: <axLwQffXmUNfUS5V@ashevche-desk.local>
References: <20261204015217.19216-1-me@jakkapong.dev>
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
In-Reply-To: <20261204015217.19216-1-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 08:52:17AM +0700, Jakkapong Saksrisuwan wrote:
> The KX022-1020 is documented in the binding and is used by the Microsoft
> msm8226 devices (qcom-msm8226-microsoft-common.dtsi), but the driver has
> no entry for it, so the accelerometer is never probed on those boards.
> 
> Support was added once before in
> commit d5cbe1502043 ("iio: accel: kxcjk-1013: Add support for KX022-1020")
> and reverted in
> commit b01b559682f3 ("iio: accel: kxcjk-1013: Revert "Add support for KX022-1020"")
> because adding the chip to enum kx_chipset broke the ODR start-up times
> of the KX023-1025. The driver now describes each chip with a
> struct kx_chipset_info, so that problem no longer exists.
> 
> The Rev 12.0 datasheets of the KX022-1020 and the KX023-1025 have the
> same register map, the same CNTL1, ODCNTL (ODR encoding), INC4, WUFC,
> INT_REL and CNTL3 descriptions, and the same start-up time table. They
> differ in WHO_AM_I (0x14 vs 0x15), which the driver does not check.
> So let the KX022-1020 use kx0231025_info, which keeps the INT1 routing
> in kxcjk1013_chip_init() working.

Everything is clear, thanks.
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


