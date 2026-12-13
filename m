Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169474;
	b=23NRu2KnbwfQB2x8pS2jOpsIRrtRjEbijC7Em8kJNXvvC/HYZIjZIekaUkPNqT+N/7kJ
	 B56BtEo43wzruZt8IrLy6MaQAU2fK8VlT3jHkDAXEKxsb4Af1J37fyFNmXAfSIsOMgXNS
	 QqFt3gFqMGbexWTIfxwZbgvzrGogr+Vq9vvxdNApUvfKAJYlVKraPGR4TB8JujNAr99C5
	 7patl1nHV+KiFVXVFDvLGzXyKyYofq8tL/4QRjpA7Nv320cgHqeRYxfmeFsJT+H/2re2e
	 V01K46TujWLPQjawrfN7EHSd262pvhruFetXm7yBjPXp6OzQqW/Hn/d+im1SeivY9ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169474;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LG1k4RD1mEraBCU6LFYwz0sxF7rktKZjETajz/e6cIg=;
	b=ornirJ7XX9eiF8CuZmH9vBnDJSDn+Nv44GAfy4DE5AU+M3APg4G/xSBcqkyaaKfSdWWI
	 7X7IFHGMyPddwOBc4CZCTXBtAkCVJNjPT1Fno1Ct+Wk8tgdB8OGx1bm3tohLFUHvbZA20
	 2waCdXztPS2QoSJAEXMCuodCF4JGf91jn7L8mJ3JQKdfBEVqD1pCxAfGUPBzKQpGGLVXq
	 SaZmPb3Nv7/IxUwtg6/nrkVhcYwwGA2uDt7GTXxbI7PLbWUhQuCHUIrdZota6i9GOcUKo
	 usV6e8XOdkr/5EnRwgmJyH9BbR884yE6GmJJiMWWY0pPaEf7heqRARgJYflrvgvuGJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cwzR1On7;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F6C606A31D;
	Sun, 13 Dec 2026 13:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cwzR1On7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797169474; x=1828705474;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LG1k4RD1mEraBCU6LFYwz0sxF7rktKZjETajz/e6cIg=;
  b=cwzR1On7Ll1U2g3DH8T7BzoeJESIs8V075ZXG2vK7KwMVg7Tr+atyiul
   MVuPwXxZIghRHDPBqVBNj7kgAkAqrNnJNl5iza/FoplVpHXYpGDyG6Yt3
   RJ5Hpa7qNZxBYJy9wJ9s5VGAnsrXSbGl3vUfEMTcF3x4HFXBZSsfzr6e7
   yW4a38w7zt1nsZjgNdyGer84sqUMF6JsiniAiX3/dUrTK55LVB46by4v8
   805mbhsEww3HDiarXizK7Gg+KCFi+Y6N3X0cf3Z+1++NyTlbQUotEG8yA
   w0gVgAmeUVLR5CBWQoUUUFE3mJumLfsiUCKoIPYpXeCuyNxsFsxNnPcod
   A==;
X-CSE-ConnectionGUID: NvsRGt6yQIqalWg/f0tSxQ==
X-CSE-MsgGUID: 3NgO+5DAQeWsKQDmCKY8xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6223525"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6223525"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:44:34 -0800
X-CSE-ConnectionGUID: Yf3nINDjTDSyoeWPft24qw==
X-CSE-MsgGUID: g9HnvLiLQKG1ktvkn3HlAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16831501"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:44:30 -0800
Date: Sun, 13 Dec 2026 15:44:28 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: npcm: initialize wait queue before
 requesting the IRQ
Message-ID: <ax6hPAIdFN6Pepaq@ashevche-desk.local>
References: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 04:21:32PM +0800, Yuanfu Xie wrote:
> The wait queue is initialized after the IRQ is requested, so the handler
> can wait on it before it exists.  Move init_waitqueue_head() next to
> mutex_init() at the top of probe.

Slow down. Read the comments already given.

-- 
With Best Regards,
Andy Shevchenko


