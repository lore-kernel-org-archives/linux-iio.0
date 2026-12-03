Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294960;
	b=2HHI3XREf8F1/E6ERVsebdKKzeKY+RUI1cSXAxx/osJZmGumO5Ba1qE2hAsD/J5w/mnK
	 5YoNiDFuqm7a2Wj3RigJuFXixWrEgOQCrhmCZ1WIZ/lEgIe65snSlpL1kfo3VB1ZiV4bt
	 o3KBMoz4blNPrOHHHp6b8V0qlpfFhB1upU8C7d7ml76Kb61wsySZ94qjF79gfm+TIIG5B
	 2G159RDr5lNkUsoNHb/L0uJpORcJS9o72LHqvpVy1I1T1ruxiXJKKyV2v+6oFDszmhBIk
	 E22gSLrdcYNSPXuiwAEOLi7n/XZEJ2qUxSfX6Oyb3owipHddwBx5pbqi67/YnXLmRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=oO/c/BpECqBPu3tiwwf0LlylHiDALTQ35JO8tpWdO1c=;
	b=Fkau912MI5QdQdCbRKlecaWIg+TCohCt5IHw+nbeOs6iUfZg+knC9GRP1pOHsszQopPq
	 tyEQGDbNz8W/OuEqCaG7CUuIijvDaQO5xvyqY9tleJ7mxWbyJ/C7VhirOA4FWdIbgzSSE
	 8sQuxuwt0D4BJRT6g85rHac7bO0LZfn3SlBMHHB++W3ZALI8upOyWV4rkE4nIj8r5EUZb
	 UUoCktCTiNHcb2VcPvspSXltySsuOygFL4Bmcx9O5UFa/O4dfbuqezXdarUPEuqBwWsh9
	 kl8pPqSX9UG2JScCX+HLNjbmES90zaF3feETnq7Z4JKdco4LtDvXjM8phKtTUhZ4LeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyhomgTz;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9A0606A330;
	Thu,  3 Dec 2026 10:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B9A0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyhomgTz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796294961; x=1827830961;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=oO/c/BpECqBPu3tiwwf0LlylHiDALTQ35JO8tpWdO1c=;
  b=LyhomgTzfxT7nITRFM5hxEhpD3UnPlnc05EkicZTO7u/1HFnhVMP+LcI
   81YSs948EdkaFtJ+hKf8nUKIbZ93eo9EyYmFbmaCkLlUYK6Lm+xFdCVFp
   kId5jLspSyJ3oCI2WGMnSRdl/eXoBSZL/YoW5nlVcmuO4N8w05wqLjibo
   UuIbqWtrxGzwwr4cuj7BSxCga6RS7c44qnSRF/gMLqt0mOzkL0lvfPl3C
   O7+eVwI7vXElgXmDE4dGQbwJc5qicyZ99FoCiN3PDuy8m706YZqhK9HTf
   MnRw0+jFmWx/p4I+Ui5R15a0DJSysczTI2HhbbHsIuYXHdXS4Iw7FOEc2
   g==;
X-CSE-ConnectionGUID: pOH6HJV3R+WkOvJdHz6lGg==
X-CSE-MsgGUID: Y/4VxnlZSTmPMhyqQqlUGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5222535"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5222535"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:49:20 -0800
X-CSE-ConnectionGUID: DEiYZf8+QXWExDxoZKLA1Q==
X-CSE-MsgGUID: JMr+WOOBSnyZcxkPJaL2EQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14100478"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:49:15 -0800
Date: Thu, 3 Dec 2026 12:49:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
Message-ID: <axFJKXaMzzkLcdXv@ashevche-desk.local>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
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
In-Reply-To: <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 11:55:05PM +0700, Muchamad Coirul Anwar wrote:
> Add a fallible I/O capability for backends whose accesses may fail
> independently of address validation.
> 
> Route try_read, try_write, try_write_reg, and try_update through the
> fallible capability. Provide a blanket implementation for infallible
> IoCapable backends so existing users retain their current behavior.
> 
> This allows transport-backed implementations such as I2C to expose only
> fallible access while keeping infallible operations unavailable.

> Link: https://lore.kernel.org/all/DJVQ852J7SOH.26YBIJTQ9B66G@kernel.org/

Drop unreferred Link tag(s), if it's for Suggested-by, no need, it's implied
that it was Suggested. Moreover, since the mentioned person is in Cc list
they have to give a tag to confirm that.

> Suggested-by: Danilo Krummrich <dakr@kernel.org>

-- 
With Best Regards,
Andy Shevchenko


