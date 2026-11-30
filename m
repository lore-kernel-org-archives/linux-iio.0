Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059789;
	b=Mpy/VkpERL/BFi5JkXrMoJ5J75H2lWeRbSz84arjy9ZHkrMhLtnaoMu3Ighlo2pJ3O2o
	 fjI2FYj/3grvA7TdBJtMAicBnFl5aP7E7yzz4Y3Ci9b4PU4+yZrp4Yvj2j9WNeLz3rGtF
	 qBKD//5xzF5OVhEEF5zgBkfcf3i44rxLBjC1nRqISYtCoSpKfAzyV67rC1dnJf+FPcteC
	 7y9Nda0brOXMPfj+/Gd99lpYDNGYmYKePUx1of4o8Xf32EK5ZMIoP+fmjtb6rPy/9/DX+
	 K/pSKAmDG+STigjlrC059RI/9KlrauYauYAxdqatVjbBhe4BcyfAVpUZqz37pPO0Zvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059789;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=IRq0u6uLnxyGPw9ZavAdpnEz81EHatWggS1+EVJaJJE=;
	b=C5VTvbxMY646zTIXRhbonDwFMz1qY2htf4yGqi+hIahpTovNrInE1EbGTsz0mBo6jHw2
	 BnWuZuhrQzS8MEg/lJZgAye5ubM9WR4XJBBNuiIEpd+2WZDhMExJLurkhYtCPrOe0ssn1
	 lpqm25/NN2DR3L4aBOgYhb5CnHv2uR0V7vsO0qir9j94ziWtc0nmVsTSo4BJMBwqQibQP
	 IMfBUmqjMqf6ClzQhCvkhkj+hmSyzEsmtjMTqVD6RebLdN3/fX0lG01+8jESZusTeg5FB
	 XSbh6XVIKmwvsTuh+CE38cAZ3E134TYM905LrrhzFaGM9WDIDz905JizHd8wbmHZQNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C07VmhFh;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AE5606A325;
	Mon, 30 Nov 2026 17:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AE5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C07VmhFh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796059789; x=1827595789;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=IRq0u6uLnxyGPw9ZavAdpnEz81EHatWggS1+EVJaJJE=;
  b=C07VmhFhzw3VA/3OOKqarww3zvq5uahKGVNjqUSr8a3+GT8jIyszwxcf
   /vhCUIAkIvnqbsSk1oFdJAnIyP4SIKmzBKkd/tKYhWXTxUVhoTFYn3s0G
   FkGOPC4/2SKPZJanYwADVt8ySyBhz379A6WetOnaXpZWQSYFBn0CzAYja
   H3iSqORsbxOBZj4oNc3T12RztPGUm4rYcKT4Went78879IC6bi6S8LIsb
   hpfW0bWLv5cZoP7FyM1abpugzd8dYF/86Qfd7A9pZGp9SmGwGrXY7iKH/
   X09dxtSm8naTNQeMZ1Fso+JaxoRSC1r7qe2vOMlPQs0Qky4P20d8i2jpJ
   A==;
X-CSE-ConnectionGUID: DYx2UGg7THOTAvNPr+SyXw==
X-CSE-MsgGUID: fvYyKTX/Qfi0ezqR6Wu4ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4752877"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4752877"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:29:49 -0800
X-CSE-ConnectionGUID: gHGRyLNzRwGMGUWHWOVNHQ==
X-CSE-MsgGUID: p3Zln/QjRR+RL6ZKGiajPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13375501"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:29:45 -0800
Date: Mon, 30 Nov 2026 19:29:42 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, linux-doc@vger.kernel.org
Subject: Re: [PATCH v8 3/5] units: Add MICROOHM_PER_MILLIOHM
Message-ID: <aw2yht1hQlBCnaYx@ashevche-desk.local>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
 <20261130-topic-sm8x50-iio-max34417-adc-v8-3-6efef2782816@linaro.org>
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
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-3-6efef2782816@linaro.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 05:30:37PM +0100, Neil Armstrong wrote:
> Add the MICROOHM_PER_MILLIOHM macro to units.h to support resistance
> unit conversions.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


