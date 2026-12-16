Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437514;
	b=UBh5sxFjMt4gIqsaAFoA2jqLAKPVtPE98pLLw4rJJ7SWEqUsu8YN70658YxATtVzw1Mz
	 6m2267sF1uD91wWTgSCp4X8NVMvhH3KSuQJmXSzpIL22i4QJ5uwZcXvox/h+vz9NAr0dv
	 f26/D83XdtEnqAXBe5Z0vaKNo0LNIKdroY2rW951WtDG76R7sIQcEsp1gJHJF6TIIFpqn
	 3ExWZaXXRT/7wnODHhtB+UV3RJkW09XX1LlqNhzJkrHb8EvxZYBpOrvbSNspiZfCTt8/d
	 uKS6CAOHcb/R4mIGqxbjiigrxu9P60wTKYZHvE2TxhRbfyRuIZaDqpgZIKLbiZ3AmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=h4dBKIUgFokhgdrrobABiVeEjezwhRUZi4rZTjkWBnk=;
	b=N5ig7xbsNmNcajGGDF5MKCpywJM/8Zjk+gAnmIV+yi0gcFO7M8ueBmuMKwRKAYV3adSD
	 3ZQHAKzFq4pEnVo363VVgTghkhrUIuSFEiCvOWoKa9oi1SwTMNa0igZhtTJ+96dXXrVQE
	 0hwip3gksuMdkyoxt8utLCg/nKHEzLPv7zwdy7WhbD881/CWNynEux1mbuAMgaePacHtv
	 xEtOoN8AcpMOOIRR0NM2hDHLYIR0XwbGq2xN9gHmG0GiR6mACd3Xa+Ys7L9uhXXHuJxRy
	 qDXk+b9mGdbVqa96m/CCtDWfMj4nk9+C/EJ5vloK5rHotjlUZWKXN8l68kmKgkcKi8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NYY5D8bi;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FC8606A320
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 16:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FC8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NYY5D8bi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797437513; x=1828973513;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=h4dBKIUgFokhgdrrobABiVeEjezwhRUZi4rZTjkWBnk=;
  b=NYY5D8biFP0PQ2m+G2KrlOmVujC6BnqQgkrCusF2hB6DAdTP3wlDW+tv
   HFZQtMvy0GI57HW2JAwlOFK/hzPVAv7QtfCN2xCIUCF9Yc9+NcEbMj9ih
   hQ5PMmudTivgE59LlqLpU5qpaEcGBZnyXvFLeAmqC+tsYrspAEWdSDGrg
   2h3KHaOFPPB/Wl9UIuyJrATLa0nXAxoSyrkhk/ZcrFqC6DH08kwGOtxxc
   qeIAOt8JW3DCChRsweRKaMFZCtvea8RV1xiQJ4Lhx923Qi+rYeLhkYR+/
   54M3l3QaRU21Ft0EvlWXTrkz7KOEcG/Wl58h8QSzpO9peMYNWj/rmn6qs
   w==;
X-CSE-ConnectionGUID: PHDG2mU5SwOzRfIeJS2b4A==
X-CSE-MsgGUID: sK3nzZJGSLKHwXCuxMDU9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6499836"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6499836"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:11:53 -0800
X-CSE-ConnectionGUID: TYUS1oAeRhudvOFraTKNeg==
X-CSE-MsgGUID: XSYMro5RRx2May5meiTYUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8905909"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:11:51 -0800
Date: Wed, 16 Dec 2026 18:11:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: He Xin <hexin@hexin.host>
Cc: Siratul Islam <siratul.islam@linux.dev>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
Message-ID: <ayK4RJMUpHk2GVBv@ashevche-desk.local>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
 <ayHptuaj_4fey7r-@ashevche-desk.local>
 <921f1dee-0575-431b-abb3-72ba271870c5@hexin.host>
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
In-Reply-To: <921f1dee-0575-431b-abb3-72ba271870c5@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 07:19:33PM +0800, He Xin wrote:
> 
> > Yes, this is almost good. We need to think how to get rid of that
> > ext_info (or minimise it to some boolean flag) to get better approach.
> 
> In a separate QEMU prototype I tried a channel flag and had the core
> create just the sysfs attribute. On a synthetic device the name, mode
> and contents of in_accel_mount_matrix were unchanged, but
> iio_read_channel_ext_info(chan, "mount_matrix", buf) returned
> -EINVAL instead of 28 bytes.
> 
> iio-mux and iio-rescale copy the source channel's ext_info array.
> If we use a flag, could the core populate an ext_info entry at
> registration and preserve the driver's sharing mode? In my prototype,
> keeping IIO_MOUNT_MATRIX() with a common getter preserved both sysfs
> and consumer reads for all four sharing modes.

OK, thanks for give it a try. For now we need to stick with copy'n'paste
of ext_info then.

> One case for a separate firmware reader [1] is st_lsm6dsx. It reads
> one matrix per chip before registering several IIO devices. Would it
> make sense to factor the lookup out of the registration helper so
> that driver can keep a single firmware read and its shared storage?

But isn't it what current state of affairs does? Or do you mean that
IIO core should do that?

> [1] https://lore.kernel.org/r/axfCttxe1PJyTLWr@ashevche-desk.local/

-- 
With Best Regards,
Andy Shevchenko


