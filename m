Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646526;
	b=5UXNCyXRejwGbdy5eZyhJQLQMm0XD9fS67ymCrm+Dp0W2etfOS4aARf6uVj2NyJDcGy5
	 txZ/ya3Xe451aHmxnO102uPyLFqkCkoP/99EZbiiyqnTHKNd4gx1T4uiwPM6Px0Vnw/a9
	 /txDNlla7CxbtFdCo5AiQPNjJqmnfFGYky6JVRUzbCbcRYy3rqZCnvUnjI2xWtokWZfYQ
	 c9EYPXxpuutByeBRWR9mn9+03pwsynr86vom0Pf7u4XnKc5tSW1EVvzre8e/pV2VslQmA
	 5Ai2YHTLXV9HLTMJAwgLAPC5e2Br9rPr7PmK2pniacRhCl8ubqYoGjv2cMLdLpL3iyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646526;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=VA88P7q1fqgtrUhJ9d4tWAk1DsauhDoBwyG3rtNTcDY=;
	b=WbZr0SU+2NjhiNf+O0vwgCeK75NpPTH571E61T5Go9AYss/81mUTAg/QWz8M1Jz30Oay
	 2smXY2pi2C7BTY5D9JhnvELdi8jFhyKtLYu424PVix0en/pb4zZ2ZznIPzavDwXafuLAS
	 jdiAF+Y0xRbdTU+eRfoAJ/p6kto5zE9Kp2u0dxbJDePsZk/kG9Mh6gBXV6eY57Cg87+df
	 PYQ07+pGIPIxwUAPB0+U4IOhLPZ/kM3bxO+6zpwPXSH0FuDQv7dtNfE1S2ctsYV9XRMLY
	 sZG10b3Bc6A/4nlsvSHq1uVXswjCfsy+qCSgeNT2zP5j9PKW21h7PqltzdnFRkS/f6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="bZlAh3/x";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52302606A32F;
	Mon,  7 Dec 2026 12:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52302606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bZlAh3/x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796646525; x=1828182525;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VA88P7q1fqgtrUhJ9d4tWAk1DsauhDoBwyG3rtNTcDY=;
  b=bZlAh3/x4fx/U985bLHu+7eO72JEBCwqMP3i++XgDtlfmYQptUlNUvD4
   cCVglbLPHuIpItzYF9ea8avSxeyAk33aS4j9mcaqo0ysbs2BIjngPLXUD
   UEkhDD+/XtB7BKPEcs5MGL8eqQqFiymtPRWsk7ApoEFvTHGN97kX7bXa9
   Q2I6I3IQbR3Sr8uN2ptXd9e5ZDIpJgrsaHFRWtKkyPyrSmOkAaAHjY4OZ
   KjPcseMwZYON/YvBzbsLd1SLVp2GnFgHT39ragvN3TpSoHJ0QOaKOXzoW
   OqdydeZkZumF1INf+QBddV6Kcw+sDG7ozHlfXMCHJ+GUfUpYZpb29KlHP
   w==;
X-CSE-ConnectionGUID: UhrD6nYsTi26r1ZgTRhLIw==
X-CSE-MsgGUID: mrrjB1JFTVy0RYswfGdG4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5536673"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5536673"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:28:44 -0800
X-CSE-ConnectionGUID: zrodbpsRTzS5djnejvwNJw==
X-CSE-MsgGUID: /9jvMyNTSDufQxPtWgUmCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15158028"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:28:40 -0800
Date: Mon, 7 Dec 2026 14:28:38 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Rupesh Majhi <zoone.rupert@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux@analog.com,
	linux-doc@vger.kernel.org, linux-iio@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 1/7] iio: core: move iio_get_debugfs_dentry()
 kernel-doc to the C file
Message-ID: <axamdkuIovakBJQh@ashevche-desk.local>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
 <20261206100326.45569-2-zoone.rupert@gmail.com>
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
In-Reply-To: <20261206100326.45569-2-zoone.rupert@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 12:03:20PM +0200, Rupesh Majhi wrote:
> The kernel-doc of iio_get_debugfs_dentry() is in iio.h, above the
> CONFIG_DEBUG_FS ifdef. Move it next to the function in
> industrialio-debugfs.c.
> 
> That file is not in the generated documentation, so add it to core.rst
> to keep the function there.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
assuming while at it you add Return section.

-- 
With Best Regards,
Andy Shevchenko


