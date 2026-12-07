Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646622;
	b=nM9EtxZhQ3zpcf/5xBEfkR7OdJbf97bbaYo7t96pVq2lPhrh5DQdEdrJy/wGbpUTbUD7
	 1zYohTHksFMsZnQ4R+BddMBl9xj3Ap39yexl5z1wPp0H2V6pNBedGZ3Cak6MFneoo0Ece
	 fFV9ekYm5QTCEOGGQXxLEjl8HjezumQ/oVWTZbNP5NEMy8Qhp3kYHLQmRzr02ip3pbm9e
	 nSNMiy8WTm2fb50k0+amEEO0Sw2yRJdMeu0ClHbU2pBGA/naq9PHNg+VG+xnIoF31WkoR
	 Zivlcd0CQQJFuFU5yFT6mMG1Q9F2RsMZzLY/ItDay6q0RcTig4th8al/DP4j5Uz8Dtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=bXz+Rzwsfz4sBvkwjwAOrWvBm4SIPWG4eLp9T1djOG4=;
	b=NceenKd+y2Ww/wr80z1zSwr+U4u/mfaU6wLyUSYsCUV/LYc9kQd53Bc5a47/BT3xoGVW
	 td8pcMU0SOJuYZdJpApcdM9jxxAJE0CQ79FlP2I/zM77bvjEd8Db8FXW0ImctKTXbsT8f
	 hGmsB2oz9e8l5l3fu9MegaTwWeKAYjt0pi8ci/xqoH4O8TsZ7bLTqg0fJcJN5J79UTTQc
	 Up5CXPdKPQzAvaUHyBWcYOVyZVb5V6qfkAsMU0Ky/8JvO08lvO0cosADfWI0zv7pGWjHm
	 Fmespg5W08sfuUONIX3Az+Pk/jwLkLRuW8nRpl4BFisgPw9rua0FFBbiYnuPd8wAiKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJvd0jkE;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99664606A31F;
	Mon,  7 Dec 2026 12:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99664606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJvd0jkE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796646622; x=1828182622;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bXz+Rzwsfz4sBvkwjwAOrWvBm4SIPWG4eLp9T1djOG4=;
  b=mJvd0jkEGkR9Pv+W9NGCwo5RPrsdAGm9QWM561xldYPmGku67o2D8kUr
   oAdA3HbTSAGiNcylWiTk+caPCPeCMVe2Al1uQ3sLQMI+iSybyo6djG2mi
   CUGdZQrsna5vBiMpXpOUqPV1FVjBcrE5EyZQA7OM9Nx50NvTXO37/dWHx
   pN3q8NZUB7AiTRYajbOzETs4pDV0xecpOLDfwMk0OUH+XQoYmC+qwMH4p
   y8Fhp+zaa5vyUUV8gqZUDG2iT4bM3qht2nLklDeZ30GJa9RsyL2Ir2yIS
   0kUQXVRGCxjA4o8Dk5mLdghh0YfCFiUrO7JVCCBWqYTJyVF3oVE6OVvAw
   g==;
X-CSE-ConnectionGUID: F99TBGtKQaGIZslyKA7H9w==
X-CSE-MsgGUID: mJlJKb5FRiKBQebpmsDV4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5414628"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5414628"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:30:20 -0800
X-CSE-ConnectionGUID: H/beR3apQ+STaEB418X36w==
X-CSE-MsgGUID: nfvd0wqqTXmwkeTYCrNk3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14953243"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:30:16 -0800
Date: Mon, 7 Dec 2026 14:30:13 +0200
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
Subject: Re: [PATCH v4 2/7] iio: core: add iio_access_debugfs_regmap_reg()
Message-ID: <axam1dP11hQMh6DR@ashevche-desk.local>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
 <20261206100326.45569-3-zoone.rupert@gmail.com>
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
In-Reply-To: <20261206100326.45569-3-zoone.rupert@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 12:03:21PM +0200, Rupesh Majhi wrote:
> More than 25 drivers implement .debugfs_reg_access() with only a
> regmap_read() or regmap_write() on the regmap of the parent device.
> Add a helper that looks that regmap up with dev_get_regmap(), so these
> drivers can drop their own copy.
> 
> Without CONFIG_DEBUG_FS the helper is defined as NULL, like
> adis_debugfs_reg_access(), so drivers can use it without ifdefs.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


