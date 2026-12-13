Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169437;
	b=m1EGam58+EcIn71Y/JcH7bmj3ZBZzPtFe9/vSdnRFJO6Tm2R9ftw5mKKtJRnHqRuwF1e
	 AqsYnPGpbeXRWxK+RUPb5DoWdzyYpoRZ27lQB5DJvZoIigsXQCqrEn/4XuzVgPZYDo8qV
	 +AyUaeX/5PBF9ObVrvBI8z8APttUpoZsMmwyrdzy9DyZ6WG0AYGizDYiRDmfTrVYdcjJQ
	 85Waz4KDJuQBeKRM4ep3SExyS0aW101h9I5Ea3jTxreC3dg62X7J/rVMPwsPOIxLrbiXX
	 z70RAGk98WzPGMcp46pY1bIKvg0VK3UjNwkD3jYorXbXVxCRB9mJ4Sq5/fOAyLofrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169437;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=SwUBSwdqHfUIpGSziAaqR14tYzddswRXzxPo0pPjEto=;
	b=XCrcsgv8gvo46Bvij9gP99J1wytkeCAncXN3XVfTCWR4gpIFVgOgRCDt4Qf18/yXUGyS
	 2uZL2EtobeBibPteHQVeskNoV6/fkCfaRlpjkmnX/IW9SpL8nxdv/mfdpe5r2Zlb4WBcj
	 TxzeLUiidcBjazTu9yh+pYJCbbZriShhavGBgomJ/88xWDmHvvqg37fFJ9DGeW1hssXy9
	 7X6DyUdVv4ujxlnil3X/lTRuNwzV5id/AVD+XW+40QSHf0bmUmYuTk+JqLTgN867Rn8Jo
	 SzJ1eWSsVUzeLLjYSGyBcRBjvKeTEYCDJM7SqLUn/ICNJBh0KMH3vFmZi4epC9M7wug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jbinLMKk;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91747606A327;
	Sun, 13 Dec 2026 13:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91747606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jbinLMKk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797169437; x=1828705437;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SwUBSwdqHfUIpGSziAaqR14tYzddswRXzxPo0pPjEto=;
  b=jbinLMKkHV0u5Hj/9EkwEiZxJK1NmQ9qsypaGVMn3s9tKxbv0vAKs/N4
   TrCU4hFIwY+CSa66p3ZTMA7PdPugKCQuikQuaPkq/38oeGi2Pm3HqNkcX
   63YI+UVbF9rh94+6tOl30kWqtEQE5/fGLKe9YY5/Qdg4SjasqysqoULO4
   cXSBCFhfRqiTv6AZE9171U7wHtfL/axYMPgXomZc32tCVt/Lh7s2+4Lzw
   AbLs2lhh3C5PnLkWjAwlfeFvJyUm/f62inLaJ0ZMHjLQqcSi9Q7U5Jo6j
   3p1nQPmqwos3cVele7SOHRXbIoQYh84TR8AzAPgHpqVF75TEbEfbPOMHY
   g==;
X-CSE-ConnectionGUID: FezS+1NrRa+ZO1j6bcV2GA==
X-CSE-MsgGUID: EPq4s6/VS6m5sE/9km/ksw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6126195"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6126195"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:43:56 -0800
X-CSE-ConnectionGUID: IqVCLpSfS9+AetNxpa9xxQ==
X-CSE-MsgGUID: l4pCgrvWTlysmbmbh2Xegg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16389013"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:43:54 -0800
Date: Sun, 13 Dec 2026 15:43:51 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: berlin2-adc: initialize wait queue and lock
 before IRQs
Message-ID: <ax6hFx-lW3hjkGwe@ashevche-desk.local>
References: <20261213-b185-v2-v2-1-b433a0ded4a2@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b185-v2-v2-1-b433a0ded4a2@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 04:21:30PM +0800, Yuanfu Xie wrote:
> The wait queue and mutex are initialized after both IRQs are requested,
> so a spurious interrupt can use them uninitialized.  Move both
> initializations next to the private data setup.

...

> ---
> Initialize the wait queue and mutex before requesting the ADC IRQs.

No changelog. Or no version to what the above (in case it describes the change)
applies.

> ---
>  	}
>  
>  	priv = iio_priv(indio_dev);
> +	init_waitqueue_head(&priv->wq);
> +	mutex_init(&priv->lock);

Why not devm_mutex_init()?

...

I already said you, stop spilling tons of changes to the mailing list. Try with
one first, establish the pattern that got accepted first.

-- 
With Best Regards,
Andy Shevchenko


