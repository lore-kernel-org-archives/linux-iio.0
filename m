Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660584;
	b=kbpRTXVnouWkFar7lhgR92A5Xr2AVQ3Dj/Pd53OPPspD7mRvJaNML8xxcA2qz/UcMpbN
	 sYsaCpj+60hBElhmC1m5uxC2ISz+SqNbWU35y2PKbHOtPZehMUDJxlaLX6uMNpQ9sz97F
	 iDrtRBDObN4omFyKNoFLpewJiEgeimshLjdHxLW6FTWDC0K26N0iewUmAnzN+offGEEZi
	 LC68fZp34ui9q3hhyvM/ZOxcvTcF5rcI67AAkb4D3D3YFOjHQWIv9311+T15U+athUQA/
	 ox8EyJTcaZz58yMj4U+nmqyaQQnexSU3FgBmZoVHIYnWU47FGkzmQ04IZJuQ7YtwXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660584;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=NxvAX6wj9hTguvI59Wq1VDBt0Rhor+BT5rvT1cglaKA=;
	b=aBIBOK8nTL14NQRqpinavNTVVS/xXa8hEircBBR2N6ZRmyCGmJFvlUTVuBVzo5XyMpEO
	 4X3B3Y0E+NNd85yrj1A/GI2Y3epdsYsj1CCbso2OQm7N6j4wqBuauqgNLieKVUWFwmwGy
	 vX7yh6BpfraU6sQ+qdAKio76gpqJ5H428yY0Lk3kdtzIb8HMp+Gltr8o5JU13sl1cFtPJ
	 JJ/8R7g+H+a/L+0ddw0iZI18HKNZvTKAcVePtdhrbbHuZEly7wF8qh+2frAGQmUi925nU
	 8VDb+4FLdUEHhLGHXTO2+/SGMm9Ime86JF2b9xFLgGb52bU6EdWJrlq5crfwADKfbLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mxglEOX0;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CE7606A31D;
	Mon,  7 Dec 2026 16:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mxglEOX0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796660584; x=1828196584;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NxvAX6wj9hTguvI59Wq1VDBt0Rhor+BT5rvT1cglaKA=;
  b=mxglEOX0s/E3AFSPhLUtNUe1LAkP4eMe/6JJrN2bJp1JUlKCz+Ujlxs1
   nIe7Gospz9wptlc8I819nj53tLDXsNkvFjT8WIO1u/wv++ZA/wL3JPbMI
   FUtNzQ5amAl6/L0WkuLm0Mm7so/pfuYkP5fUGUPKJG1+6IUrK3ocsD5Wa
   MIvK3AwUW42Uhop/REFwd4R456Emi10rxNjzDSJ6vODA+d0vydxCv+A2N
   8y7aH6mMUVGbYgNh8zPQV+pQd1X1zfHRK78e60WnMwPeJSkIUKox6n0lQ
   KrMopv+8mN2LMtodHix83vDworzXYbq9XEwhJJ9TZ+7vI4ikpsPSBID+J
   Q==;
X-CSE-ConnectionGUID: ffythcPJSyG5VN1mXz9bXg==
X-CSE-MsgGUID: DoOuGwagR2moOrRUju4mjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5581639"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5581639"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:17:09 -0800
X-CSE-ConnectionGUID: olpVto+kQ16J+uKIE6wrZA==
X-CSE-MsgGUID: 5iv2druCR06o/l5bQBTooQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14872551"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:17:06 -0800
Date: Mon, 7 Dec 2026 18:17:03 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: robertijtsma@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/2] iio: light: add support for ams OSRAM TCS3430
Message-ID: <axbb_1ebGbsQ1sYE@ashevche-desk.local>
References: <20261207-iio-tcs3430-v6-0-85274d6e0baa@gmail.com>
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
In-Reply-To: <20261207-iio-tcs3430-v6-0-85274d6e0baa@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 02:18:07PM +0100, Robert Ijtsma via B4 Relay wrote:
> Add Devicetree binding documentation and an IIO driver for the ams OSRAM
> TCS3430 ambient light and CIE 1931 XYZ tristimulus color sensor.
> 
> Tested on Microsoft Surface Pro X SQ2 (SC8180X), where the sensor is
> connected on I2C at 0x39 and used for ambient light sensing.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
> Changes in v6:
> - Replace struct tcs3430_scale_spec with a direct 2D int array and
>   declare loop index 'i' locally in tcs3430_probe() (Andy Shevchenko).
> - Document and clarify the minimum-gain clamping fallback when
>   !gain_in_range in tcs3430_set_itime() (Andy Shevchenko).

No, sorry, you are not supposed to issue a new version while the previous round
is under discussion. So, NAK from the process point of view to this one.

-- 
With Best Regards,
Andy Shevchenko


