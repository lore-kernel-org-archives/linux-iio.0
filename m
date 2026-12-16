Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422691;
	b=KEfiHVTjhGW+z53XbW4StOT55goXzCjF5wGzgNbwpXfyZlCuHlTB1iA9C6dm/oYxMAdP
	 9IXoAWwDvzNaWEVbDXAVgv2sHjQf6MHATwhgx26wqmC307aA31K6+znMT3Osuo6JC2tNy
	 twJwtMPXx7nYKhPBt9hQGhPvZm/jShWciGeevUxX+tcf45CeqmYDGuZhfBHxlQIqlVFjq
	 DbZEJRsG8yOpkz0m5TMBdnD9hmJZpnfZjRlvVSbLD3V0LAbG9lpYZI0PQOlHQFaTVa2j7
	 Fn7nsnBM4XEtmm/Xdltxphc06dz5ehQytSaJGHxcz9IlyWRIeiA2lKrYYjMhZKwKYuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422691;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=QWKulUoNEHLFATv2ksF+lwAQa8BWxWueT3fCe5T0GKY=;
	b=0uC029CmO0cD/4JRE9kFsgHgTc+SlPpzq0C2Vje5D/JNU2mhruxc5MrdtT3mo1iUgZ96
	 pTvxHXqIdXqkyulRdj22BDk3dMYciEOT66jfahK9a8wqAjTTBweC3q4phcOaKEoflv3M2
	 XExwoVOehIvvbetIz+BkM69F5o9Mlm5hXqkcQJuSezo824AM6utM8bHVEbJxumEgk/XPk
	 WboqDz5CLTYsGt8VcP18CghV4lR9j/2uxwsSVBpgmhDw94oYxOriMbTy50iainXh+V/Bk
	 JVmBCSqNYW/7HvogZsFVoEmHKvebBE9JTGFxwLyv4p5K44sdMCAZe8L5GAKsqrAxA9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gI4xMTjM;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871D5606A697;
	Wed, 16 Dec 2026 12:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 871D5606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gI4xMTjM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797422691; x=1828958691;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=QWKulUoNEHLFATv2ksF+lwAQa8BWxWueT3fCe5T0GKY=;
  b=gI4xMTjMmH6llJMPeArR047QWB2fTrkcIwbXG6IgL2haHE/318rKPuKA
   Z0ei4zrR5e9mSpaSx7L5TcnHGuYLYOiZ0zvKSWhUcY0gDeA8qB+2V/gE+
   BGSOP4H4CgLt9CUGpG3Yr5sUybu1XRrJEXg2ZrWoSUKrRLsyWnMy5u24E
   eaKY0k3lLC1owMcMqFup3YfeHhphmna2Im6HVIiWcdfxmTl403XLJpo6f
   qYIa5alpt4vnTDU1pAtDu5pyJFkbTzKDQD+nf5f2Kq80jzRoSRdbuO+Pt
   B5uFIf6/4dZx9p9toDG/UBmfDPvOsTdZZWxf+XaPo9GybRYtZmgilUKLL
   g==;
X-CSE-ConnectionGUID: b2GrW4jCTEuMFwCqg/X99g==
X-CSE-MsgGUID: 5nCQCNJEQ2mHMJSY8RICFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6529170"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6529170"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:04:43 -0800
X-CSE-ConnectionGUID: QOJ0NEzPQtmO3gZwNpggGQ==
X-CSE-MsgGUID: SGo8s4+yTRym4bmnsA/4TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17413382"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:04:40 -0800
Date: Wed, 16 Dec 2026 14:04:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v3 2/9] iio: adc: ad7793: sort includes alphabetically
Message-ID: <ayJ-VbyOREjnuYin@ashevche-desk.local>
References: <20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com>
 <20261216-iio-adi-legacy-platdata-v3-2-e1f7fe5e40b4@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-iio-adi-legacy-platdata-v3-2-e1f7fe5e40b4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 11:12:32AM +0000, Nuno Sá wrote:
> Sort each group of includes alphabetically, so that the following
> changes can add new ones in the right place.
> 
> No functional change.

There are a couple of nit-picks below, after addressing them
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

...

> +#include <linux/iio/adc/ad_sigma_delta.h>

This is too specific one, it doesn't belong iio group as is.
So, leave it as is.

> +#include <linux/iio/buffer.h>
>  #include <linux/iio/iio.h>
>  #include <linux/iio/sysfs.h>
> -#include <linux/iio/buffer.h>
>  #include <linux/iio/trigger.h>
>  #include <linux/iio/trigger_consumer.h>
>  #include <linux/iio/triggered_buffer.h>

With the above, add a blank line here...

> -#include <linux/iio/adc/ad_sigma_delta.h>

...and here.

>  #include <linux/platform_data/ad7793.h>

-- 
With Best Regards,
Andy Shevchenko


