Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765398;
	b=uyimcu5GFRnRMelZJJuqeo51jlg1NTslehLBuPB79inRhY/DsmB0/kyKIpxjZze8Etff
	 DqESqZomM7sOOUqGmxMtL552Sr+3A7/ayiZKPWaXu3A9HmHXi017seyEkH83lF6oWldQa
	 lzlXm+KgDVrJIcETiWb/INNJ830QOr8KRuoQxH7DkHDktcDOw3n+z4pGfrcv0tzHKJZYj
	 CFcFKmwnm0R9dWgN0QqRR2HFzhdE+l6cH2KHG4cFogVtplSN/TIddNT0G++K5rnefjkLE
	 ltFYbuKUoVaVm4JAk8Cf0ooUSucTjNqf8V03kcyrcJzAH6oJmmC477w8hgua92LX3dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765398;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8yyoRuM4UiC9ddTosTXA/B9z+ZsHIrNJ+F8ucjw2+2k=;
	b=th+tB+1jfCNrtaWIBSCR2WumNEVtuhkN/QA3uZTUzgAfb/OJuHheK/Yd1Ow8RDyokuwT
	 K/6NZqUvj4LcpOu10+uvtBdqZFdgVTYlXyXDr2gI8HRReN7pZAZR8RtoMWLWv/JHM0pNG
	 FPCMXxmAv3R0AJcHuGJs31BEqJq0R1df4OEXFH8lO2u3qj1wqXw66FBtUceVNgZuAzOP+
	 d1kQSgNev9lRvU3apzFyubfpDl/K3GZmflT6V+km8MTg/fJi5T4ZUYkqdoizYze6CFvSW
	 XHmTuS7MSt9MstSAsFC/EksrYFT23IwPcnQdXKaZY78IuqBrMGkodcbI7srp+u3Ev9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lt7hEh7g;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF65606A31A;
	Sun, 20 Dec 2026 11:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lt7hEh7g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797765399; x=1829301399;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8yyoRuM4UiC9ddTosTXA/B9z+ZsHIrNJ+F8ucjw2+2k=;
  b=Lt7hEh7g1jmtpbT/ojR+EHj6ppDqDqgoq5K6TuSrZYyo019/vXs0fG8P
   ARv0jSK3Z7L1deAr+5UvvS6hbVaRe/cXW25ETohcncNYnZOD183em1435
   sB7g+q11n7uTNQQy3/Gn7vsWI/IBmuE8r9mUVCIiqTjdlr1ZooLjPBRMv
   Ba6EDXvV4pVWPcDsXuMLLufph2tMqJ0zpTY8z3JTmOVfwC4j1jyAlHROl
   kWKSlVvHCTZf9WzReVKgGaxQ1xb9G94Xs5nz+F+VAbyMtdnyRmLx+RayU
   2dvZv6mTFHrQYj+Bdzb1DPC6QdJNuMJIhr++UOOvlBqVPNosQGcp5Ic3+
   A==;
X-CSE-ConnectionGUID: zNmucakFQcaggtnJPp309g==
X-CSE-MsgGUID: JwCnjOeRQaO1oVM2bMBbog==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6787126"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6787126"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:16:38 -0800
X-CSE-ConnectionGUID: iAzaM/FEQnWaLtOjHgmc6g==
X-CSE-MsgGUID: olVVdVywTTazXKb/olXYLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18341510"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:16:35 -0800
Date: Sun, 20 Dec 2026 13:16:33 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com,
	linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: adc: ad7124: reject a zero scale value
Message-ID: <aye5EarTlY6tjudA@ashevche-desk.local>
References: <20261219164054.155340-1-vineet789thakran@gmail.com>
 <20261219164054.155340-2-vineet789thakran@gmail.com>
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
In-Reply-To: <20261219164054.155340-2-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 04:40:53PM +0000, Vineet Thakran wrote:
> Writing 0 or 0.0 to in_voltageX_scale reaches ad7124_write_raw() as
> val = 0, val2 = 0. The IIO_CHAN_INFO_SCALE case only checks val, then
> divides by val2 to compute the gain, so the write divides by zero. A
> negative val2 is not rejected either.
> 
> A scale is only meaningful when it is positive. Reject val2 <= 0; val
> is already required to be 0. The ad7780 driver, which computes its gain
> the same way, already rejects val2 == 0.

...

> Notes:
>     Testing: there is no AD7124 here, so I ran the real driver in QEMU (arm64,
>     KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that emulates the
>     registers the driver uses during probe. Writes go through sysfs ->
>     iio_write_channel_info -> ad7124_write_raw.
>     
>       write to in_voltage0-voltage1_scale   before                       after
>       0                                     UBSAN: division by zero,     -EINVAL
>                                             ad7124.c:879, write accepted
>       0.0                                   accepted                     -EINVAL

So, 0 gets UBSAN, and 0.0 is okay? Why then we prevent 0.0 to be passed?

>       -0.000100                             accepted                     -EINVAL
>       0.000598                              accepted                     accepted
>     
>     (UBSAN reports each location once per boot, so only the first bad write shows
>     a report on the unpatched kernel; the others execute the same division.)
>     
>     arm64 does not trap on an integer division by zero, so UBSAN is the evidence
>     here, not a crash. Not tested on real hardware. The fake controller is a test
>     harness and is not part of this series.

-- 
With Best Regards,
Andy Shevchenko


