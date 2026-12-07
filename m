Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646076;
	b=YQCdMxCg+pL5nYft+9uCcst/2PwHZNSGEGbbfPZ1CxvZ1k71+pczdB6KQJAkYDBbLdRb
	 pN93PB9BU+cHacZM3XrJv6PW0EzWC8c5tWVtByPZ2jq6cd4v93hNA3WcLV4Vj/o1fb4KQ
	 /QhBfxBrSCpH9Pv2KajFBA4bC8uurwCHHh1OGZEGdOzkUWKLMOk5F9pnHmsa8DyABCuLZ
	 2LV11HDb1kPmrSYe7vXrsSi0rVH8HTXDeKJm2KWwNVnW5k9GFHH49oD2I3B1L6akEQTaa
	 rP7ShTquUFuZkgG8AwphziCFW0dmDvl4pnWkbtw1hWHSCkvhC0qaVzcmPTBi0Bm6kQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646076;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TUdEUjbRuO48NSc45lWQNLAFkJ/mmI26zthVpV7EF0k=;
	b=L3joHeUIox26Z/V086OCqioNU337I/Mpc1v0a2aitHXIT51ZshcPwfXhDvcwO6ODaHEY
	 ze0YkcfJMil2cpbxclvITP4d0XALBOqIrQpsUaEZ0WoPJybgdgSrTRQqZ6FLebH3mfzjF
	 Qo4CKyFzji2RkI8ba0CLoIiIvBnm3/GcQPkuDG9RSTF9096xdKithAaHPEo0mNPA+A47S
	 WEJpe9fDEOog6O4kYYEP8kCJ+ujhkfxZT6SXVtT9A7c2qXzQdwpFcaKyZhvtSwDhmKXTh
	 OVzlx/aqfDSzmIu68kmSiMexElmwcmVRQ0ytnwRGc0mi8kgSOVibWCzCrUiQrqjYFKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4ipHREQ;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1DD606A31D;
	Mon,  7 Dec 2026 12:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4ipHREQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796646076; x=1828182076;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TUdEUjbRuO48NSc45lWQNLAFkJ/mmI26zthVpV7EF0k=;
  b=h4ipHREQvI3U6tjiQ2z+hth0mB6YAzNrzT89NhRJHTFQaaXz9Z7tP9p8
   e3rJdoyvuubyom0AQB2w6o0OC9u3C+VoEPj/hS38Mf0orXG8QUf+wop+I
   KfyoYMxG97/dezQXNQOsnjHHc6FwDmTYpAmBfTab4imQLkCU/7+wnaPmA
   0N1rgDbd6hn0QNk1jKB2olQrIhfX45mPxpkIHUA5KE831snPAskHxy5OU
   hf6HGfOrAoj1uqtInsuBXKrzO4k8vX9v5qUbzyZO6H4TY6uoBGERazTvr
   4nuFvUvUSucRSIH+3ldoJWXnP9VV9Jw+rWTopwCW4F1/QAlLjCC2uPYV4
   g==;
X-CSE-ConnectionGUID: IUgWNeBJQo6mbczxPkHlLg==
X-CSE-MsgGUID: k7rUyKuARqSYnJNHSpSM1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5493001"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5493001"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:21:15 -0800
X-CSE-ConnectionGUID: CBeVwaStR4i6MqLyCrvRJA==
X-CSE-MsgGUID: UPKmoqvbRcGyE0/P4xNdPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14705189"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:21:13 -0800
Date: Mon, 7 Dec 2026 14:21:10 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Arnav Kapoor <kapoorarnav43@gmail.com>, linux@analog.com,
	linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] iio: adc: ad7779: reject sampling frequencies below 1
 kHz
Message-ID: <axaktp35eV52wfnV@ashevche-desk.local>
References: <20261205010555.77-1-shxzhaosr@163.com>
 <20261205095252.18-1-shxzhaosr@163.com>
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
In-Reply-To: <20261205095252.18-1-shxzhaosr@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 05:52:52PM +0800, Shirong Zhao wrote:
> ad7779_set_sampling_frequency() computes freq_khz = sampling_freq /
> HZ_PER_KHZ and then divides AD7779_HIGHPOWER_DIV by freq_khz.  Only upper
> bounds are validated; there is no lower bound.  Writing a
> sampling_frequency between 0 and 999 to the attribute therefore makes
> freq_khz 0 and the following division raises a divide error in the kernel:

> +	/* freq_khz is a divisor below; it is zero for sampling_freq < 1 kHz */
> +	if (sampling_freq < HZ_PER_KHZ)

Use (1 * HZ_PER_KHZ), we don't compare multipliers, we compare values.

> +		return -EINVAL;

-- 
With Best Regards,
Andy Shevchenko


