Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246008;
	b=UIW6qovWggOn24ohSdBWk5s3tRh73BBc8VNpE0H+B0lRCgkJVuuDephso+ISZiwpG2RI
	 L4FlmPTUqzC7GkJsg/6b3ruqGpZbFRggtFPqW8lpb9uPvKV6sx2rSPHApBBVt2Y4YcQLn
	 CHf7+JX+UhJrIMu4fXygrkgQdmJ+jV55TYAKErvJGfyC6BkxEPq0CuKofx/QbHR2UPTWY
	 yDh4h0o9j4vydc0WHHG8Ds4SMvSN45SZ3afrnHS2bNHBMmxTMyqq9JNZj3TdNgsiJBP6C
	 r1GVfzaH8TrrsGe6C0UJW5Zki+xXHbWev7Ftcx+RcZOc/wGYL3iE42jveYWE9nmw3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246008;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Fpaev3ljg2NEO9XGxzq7Dn3VEzivGjxUNTfoQB6tmuk=;
	b=sOvUQ960K7w2UoBNhNMNROZztsp+V9AOcdNIctKaNbJCG16ddchEKrax/Xef2WufgTV/
	 wuE0gJ+tToZaLa5bWwgJrxyKcDybGes/LGC5lrQ0uysSjIgHr7z3mV+qWTbIB/ovOnEst
	 2sIGLl0+TghZQCR5+1V8k7GpkM/6Bn2JzL8XFK768kTazPKWnEHhwBycw/62zUdgvqls8
	 1yW7UHt3gcdvCcYdLNL0FTYGNl+MJGeo84NOMhI5CzTtwdQTR29BWMNWeNLIXTlYRe7hl
	 fRJfF1NpFXKQljiizR++beSnF4ZJp2DxEFEkfTWM3hkcMGO4gk+tYJv1qoRao/JSmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OKfwZpHq;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FB3606A32E
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 11:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FB3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OKfwZpHq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246008; x=1828782008;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Fpaev3ljg2NEO9XGxzq7Dn3VEzivGjxUNTfoQB6tmuk=;
  b=OKfwZpHqPsU5peQy3wj1g+Zmafc8QDm932VYbORMrtvXKdLox3DaPzyV
   moKjV2IPpTyr0NOcp0pEl9MnF6bbfVkZZ12+Fwxw6UtZIqCGMYb73uzrs
   2ft9Z+5lcm0n03o4iCJJ1ET8IQhn4r7fFXtgRqlo9+FnXizRYo703VmLp
   WZRyZpDUsDd2fqxrQLFlvMt8fxX1fK/mLjABfr8/8DqzHGViwGgCZaEDu
   wt5n8dyii7R5n3RRDdBzbujjtL+jkVQdyYpQbKUmBT2KX0XRRugdgSV96
   MVpycnAdEUnUu90r9CoJ3XBuQTekShRv0T3bekqm9fE/sgv5ph7WcZRRL
   w==;
X-CSE-ConnectionGUID: KoCh4oaHSFCaAV4A2qvfzw==
X-CSE-MsgGUID: wxuEHKKoT9GGd0Cwa9oIxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6281298"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6281298"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:00:05 -0800
X-CSE-ConnectionGUID: jaT7DMnaSIKXF+XlB4zBRg==
X-CSE-MsgGUID: XP5GqZxUTFSgerdtHnzvfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16362153"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:00:04 -0800
Date: Mon, 14 Dec 2026 13:00:01 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>, Crt Mori <cmo@melexis.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 1/2] iio: temperature: mlx90632: Reject zero emissivity
Message-ID: <ax_MMTXyH7moDhJL@ashevche-desk.local>
References: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
 <20261213-kbug-l2491-v2-1-2f19634095d2@illinois.edu>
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
In-Reply-To: <20261213-kbug-l2491-v2-1-2f19634095d2@illinois.edu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 06:20:00PM -0600, Weidong Wang via B4 Relay wrote:
> 
> mlx90632_write_raw() accepts emissivity values below 0.001, which are
> stored as 0. The object temperature calculation then divides by a
> value proportional to the emissivity, so the next object temperature
> read triggers a divide by zero and an oops.
> 
> Reject emissivity values that would be stored as 0.

> Found by a static analysis tool.

Can be moved to the cover letter.

...

>  	case IIO_CHAN_INFO_CALIBEMISSIVITY:
> -		/* Confirm we are within 0 and 1.0 */
> +		/* Confirm we are within 0.001 and 1.0 */
>  		if (val < 0 || val2 < 0 || val > 1 ||
> -		    (val == 1 && val2 != 0))
> +		    (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
>  			return -EINVAL;
>  		data->emissivity = val * 1000 + val2 / 1000;
>  		return 0;

What about rewriting the whole thing like this?

		/* Accept only positive values */
		if (val < 0 || val2 < 0)
			return -EINVAL;

		/* Confirm we are within 0.001 and 1.0 */
		if (val > 1 || (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
			return -ERANGE;

		data->emissivity = val * 1000 + val2 / 1000;
		return 0;

Note the error code for the range check.

-- 
With Best Regards,
Andy Shevchenko


