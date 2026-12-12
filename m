Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072860;
	b=huQS8Glk4whA4zbPjdm5NOCV6tldc5+iv4eFsbSU67d1/X9dxCgUWMRZiow0+F4lpcuY
	 mFJ3btWwmU9WE8V6nx4207inl3AmJWL02ZpGpIhGZd6RdiP2gSVi2jfm3IYgMLupqZETy
	 SAbcqgVFBL5bGcj2C4vIZA5F/TxcEwYCvxkePz486tRN6/fofZsZaaKonWKP+LSh8QesG
	 RIk9VME0e4zeMn30NLiGHqxJmRiCrnUN4ANGf+HoUfn3fSqC1pCeK7w1LGZrmTGqGwMBS
	 f6akl5m0tJsccq3rqGs6XpI5f8B6tQ0L+a81v8rcaI6++1YRgpEtKxxqNDVFRlblh3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072860;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=NGGuZoOdd12QaVlXf8CD7NItVGL2uYx9VteWJaNCZwA=;
	b=ti5VHoePN+sM4DOlcBjtz4sDGoQ41gsccDFBzSUfPpd5SUp4PAMdsdwg8c+adsbahwBc
	 EdE74Soo5AJGspMnmX0ewo8kIC2EuIZjSrtuyqwmfh7VFLAp8/QQds/Yhriz31+N5d/cu
	 CDm3qGVnPy8vuq+hCASbagQ+khNamgiwnHsRinN5L1WClA+UXjxxsnXqvpXdxwrwPqX1U
	 hTKrZnFz6BSAGk6OaOYxqk4E+ngP7MPyEO/CXLBf7fjATDt/KJDVhxNTeQK/hhHNpUKWK
	 E4e3kk1kWw6K8ZZUanyvwWfcROWgmjql4HD96XaM2wLgc73qhQqbsjWSHuDQHatU1JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1UEkyps;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB50606A31D;
	Sat, 12 Dec 2026 10:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c1UEkyps
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797072861; x=1828608861;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NGGuZoOdd12QaVlXf8CD7NItVGL2uYx9VteWJaNCZwA=;
  b=c1UEkypsNugptbEjXRPli7bzNPbe3/Eu8FUO4d8QPGu06sAjOdxKrzbJ
   gCE/HtCHvNOwxidxGO6+4C9fvLRGdLArC5k4Fx/lgnwk51UsOWqGWjGOH
   UiP+8ueINUpjibdYCotiPXBYEQtWrimnbzNrYNuswKPemRBE6znxBs9yP
   X0jx0tRR05bLowA6iWL/gP48VYOzgOjWKKbopPZ9l6jPBJHBbaDqblIeK
   BWUvBp52R0J8QdGiNHpKQVRMaj/cgbckZXQ4CWiYI24hvF6e02kNRSmuu
   Lh1e3a6ncYsDETfsDvAqQq7/rtA4iK/y/NMe7JNpgIigvfmgGk2RLfpji
   w==;
X-CSE-ConnectionGUID: R+d+nm86TR2xN9OO2ITHbw==
X-CSE-MsgGUID: gKiU9XJ6REOMjMchd5+u3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6000445"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6000445"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:54:20 -0800
X-CSE-ConnectionGUID: icoZalvrQlyo092aw0XXgg==
X-CSE-MsgGUID: W9D0wgafTWaDCGWC/Z9C5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="15881230"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:54:16 -0800
Date: Sat, 12 Dec 2026 12:54:13 +0200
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
Subject: Re: [PATCH v5 1/8] iio: core: move iio_get_debugfs_dentry()
 kernel-doc to the C file
Message-ID: <ax0n1YxSozFGoDs1@ashevche-desk.local>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
 <20261212095408.134360-2-zoone.rupert@gmail.com>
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
In-Reply-To: <20261212095408.134360-2-zoone.rupert@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 11:54:01AM +0200, Rupesh Majhi wrote:
> The kernel-doc of iio_get_debugfs_dentry() is in iio.h, above the
> CONFIG_DEBUG_FS ifdef. Move it next to the function in
> industrialio-debugfs.c and add the Return section it was missing.
> 
> That file is not in the generated documentation, so add it to core.rst
> to keep the function there.

...

> +/**
> + * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
> + * @indio_dev:		IIO device structure for device
> + *
> + * Returns: The debugfs directory of the device, NULL if it has none, or an
> + * error pointer if debugfs is not available.

Hmm... The last one you mean when CONFIG_DEBUG_FS=y and for some reason debugfs
is unavailable? Is it even possible situation?

Note, for CONFIG_DEBUG_FS=n this function is not run, so it can not return
anything in such a case.

> + */

-- 
With Best Regards,
Andy Shevchenko


