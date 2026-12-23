Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041483;
	b=4j20/jCIhc5Ap9D03LKHHWjXGiikAWP0I8gTeFIlgzz6rweRzjtWBxwk3a/QGhxxwyzK
	 KI/cMPR+ueS/HpamWz4fhP5ymtnH2P0w7GJaejW49dcpLRVeFCfYZL0fMbLRnAcXdDbRZ
	 /9omlOBxnVd+mOndgjK7T99DZrOxjuWs8XZgDdJhd1kKB5NGea6OwwGvEXjDO3xlxgZXB
	 Z2P+F31Ky6AO3QHE3TgQPSBCmfPjjO0VYGKmoViGRGqYxhxymr7omngS077zKZgaa5kKN
	 4AR0cIeQF07yQLd+rxDaGCAHIpyYRTZ/qmwLPHnpZGBAbBpR1y5dC2y1wuFKJ2svaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041483;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=xAiltkhO4hCptYOHkYj4qotHYJbYp4A3Mlomr7qGjqI=;
	b=jHFuYvzFjEyZVQZHRl2wWF+KtPoOEqmZoiv9YHDNcNNcDmPiR3CCrn3m5Rkog4aQBA4f
	 7wF65CbIj0pDYLwqPvlBa2bjSQL5X0JN/uF5Ip7gyFseAL0tiUmvU8Bav5DCjDLna5Kod
	 C4Bq/gbm6n0BcFkBI+zIgNJCID82xdID7sUEodSJSbnEafzL18ujFCrCFwblNwhzdrZmV
	 tH9uYE/qK/geu7P/3Gqg1iqvih0cWr6roDha8mZoDxO5DeGNJBhvlc6UcKQM37CH2B++N
	 2hGZ4yLnWIelJ66rjbpL/OG8MpSZXxPQnYvawYvA3cV2SsX6pNmDo0VxbudBRQskeBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cnyv4uDB;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1C7606A31A;
	Wed, 23 Dec 2026 15:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cnyv4uDB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798041483; x=1829577483;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xAiltkhO4hCptYOHkYj4qotHYJbYp4A3Mlomr7qGjqI=;
  b=Cnyv4uDBqAgrE7wZrHMVXIJGPUPckn9iGKsmqZ/kxfNZlLwqZcttrAA0
   qjkGtuXRqsHihEc3z63dHjVL9ryPAvaDShM2bVM683DR7Ko0b/hDRrzwV
   krusbX6o84LqjJ6JbKdWcpw8eG8sjMUhzlOmDGrg54Fv1ugfyrr210L1B
   J8FRPUSQP+sM8nK0m4mDleEmvK+gbhauKV880K5B1O7xn02Nqj37qZ5Ba
   ys1owkoX3OS0H52yMjW9k8OD0ny8Y+v6s3dnoCYJW8o7oz3PBLaqbZQEq
   i5BEnJzAWvTCCVvb/Tkwy9s4bBxGKG7lri7IajQ7AnR7m/t7AMsGWjPXW
   g==;
X-CSE-ConnectionGUID: NKwgmIiIRnabTOn7YVd8mA==
X-CSE-MsgGUID: 74M1mFcZQMWCyMfjML/gwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7095638"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7095638"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:58:02 -0800
X-CSE-ConnectionGUID: c8Mxz5nLR0GX3Tp2FxITQQ==
X-CSE-MsgGUID: 16rGFOw5QVuQm1z72yD/Ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19270395"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:57:59 -0800
Date: Wed, 23 Dec 2026 17:57:56 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jared Frazier <cscidev001@gmail.com>
Cc: jic23@kernel.org, David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-iio@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: iio: Link to the hwmon documentation
Message-ID: <ayvvhHYsyznUUvFB@ashevche-desk.local>
References: <20261223112013.46640-1-cscidev001@gmail.com>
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
In-Reply-To: <20261223112013.46640-1-cscidev001@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 23, 2026 at 12:20:12PM +0100, Jared Frazier wrote:
> Link both mentions of hwmon in the IIO introduction to the hardware
> monitoring documentation. Rewrap the paragraph to keep the source lines
> within 80 columns.
> 
> I proposed the links and chose the final line breaks. I used an LLM to
> interpret the kernel's submission guidelines, suggest the Sphinx link
> syntax, and draft the commit message.

Move this paragraph to the comment block after '---' line below.

> Assisted-by: LLM

No tag is required.

> Signed-off-by: Jared Frazier <cscidev001@gmail.com>

...

> +:doc:`hwmon <../../hwmon/index>` and :doc:`input <../input>` subsystems.
> +:doc:`Hwmon <../../hwmon/index>` is directed at low sample rate sensors used to
> +monitor and control the system itself, like fan speed control or temperature
> +measurement. :doc:`Input <../input>` is, as its name suggests,

Wouldn't be better to use full pathnames as other documentation files do, like
Documentation/hwmon/index.rst?

-- 
With Best Regards,
Andy Shevchenko


