Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023985;
	b=xd4ZGWfwVlNj+3T3x3oP4r3CU5r9qliG96q5FFs48PBshaOSSl/zDF505K5InO300jN/
	 3Me6WbeJmmry7cP87n2UpHO0AwGIq9fRYY/ak/ywk11pUZaMBgRwVfoByweP0xe+YgxWl
	 7Kkss5TuRFIlQVWJOGLLtuEpDAEWu8uZy3CJu9HPuGitCPwa83rxRc0Z6GYh6w5vbs+JE
	 SqKlnBbY1DuqqPZvekUFznOFFxgDiPGGPhe+ZhbtuP/mOIpalVXpjZTcQcyjlKbiGJqKh
	 hhCE/9jrZH1WC3mePQ/oQBsIAzJzyn+hHFGXFKSpGBM8vlCSBm7FEVdSE3vmluCxjTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023985;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=5ayNsWxxXM+fO9iN9N/wMbgMv2m53BrvRzBiH/HTO2A=;
	b=SFQw1XSj2dKynmCoB2Zwo8N4Y7HbbwSIKw4KkFIUK2HAiril3JKi543vy+/6iwJg6FNG
	 kcGckaucFE4EeOYgKMN43i0lm/W2I+SkeyH4jYsXXJgTuiQSI2lQMNdcYyUjB0znp7MNB
	 o9tdOCtzYVFqSh0XxLsksxcA+z9ly4hY3E5Mi2yu7GPzDeGE9oNmTDo41cFv6djmerpQ/
	 R4CnwbJE9of8wexuVR4AGmDCYuBI/VbMZQr0EHRcCh0nBNBrRWYon5c4FoxQH0UT59NPr
	 UbDJHqw2KvAXhoWsvcdqfez0/n4dPmaBPg4M2kH8ZxG0EZhCRpdVHQEKb3iNzRw0X7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QVvhnFyH;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7D1606A31A;
	Fri, 11 Dec 2026 21:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QVvhnFyH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797023985; x=1828559985;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5ayNsWxxXM+fO9iN9N/wMbgMv2m53BrvRzBiH/HTO2A=;
  b=QVvhnFyHwVpBfl5Ca26dcVWEtiKJWRwobnav0t/JlsqJY+sYA1vZNvFG
   7Gu3F8FIHzuf8+oP1GOgca4wZ09nGzolPjMU6GaTb1/JaawYHO0m0BAWy
   YG5+RkXSjM9fOjQjKUfJWIav/hE80pH/vqWdVqAnpKjluILkuJQWagFcg
   yhuUFB53YvaHyTHIVRJlM3krDvxbxpSceUIRhkRxDhDyS0ELOZui7Siq4
   /2hfgSU6l7dERFyEw5DDMz50sgPxdNHMZMOiCHXrriEG4MJqIJIhxDWmY
   XKscbOl0fWGdKIgabd42zH/xZKOV1dFfMEgozkvD7fmCoDOV6CxX6eeSv
   A==;
X-CSE-ConnectionGUID: BJmFL6zkSnqTg+Px7Aa62g==
X-CSE-MsgGUID: XiuHTIeAR/CEIciQ9VIABQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6098489"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6098489"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:19:45 -0800
X-CSE-ConnectionGUID: dpaj6M2dTuOEtmf/dc52KQ==
X-CSE-MsgGUID: GEzzot7nS8K8wpJxLRnTjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15881614"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:19:42 -0800
Date: Fri, 11 Dec 2026 23:19:40 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: temperature: tmp006: fix out-of-bounds read of
 sampling_frequency
Message-ID: <axxo7Gs2aoaTfTj6@ashevche-desk.local>
References: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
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
In-Reply-To: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 01:53:26AM +0530, Ayush Kumar wrote:
> tmp006_read_raw() takes the conversion-rate field CR (bits 11:9 of the
> configuration register, which probe reads from the chip) and uses it to
> index tmp006_freqs[], a table of five rows. The field is three bits
> wide, and the datasheet (SBOS518E, section 8.3.3) names CR settings 101,
> 110 and 111 as low-power modes, so a chip left in one of them, for
> example by firmware before the driver probed, sends a read of
> sampling_frequency past the end of the table:
> 
>   UBSAN: array-index-out-of-bounds in drivers/iio/temperature/tmp006.c:114:22
>   index 7 is out of range for type 'int [5][2]'
> 
> and sysfs reports whatever follows the table.
> 
> Return -EINVAL for a rate the table does not describe.

> Found by running the driver against random register contents with
> UBSAN enabled.
> 
> Tested on Linux 6.8 with a simulated chip, with and without the fix: the
> file now fails with -EINVAL and UBSAN stays quiet. Not tested on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.

Do not send a bunch of patches which require the same adjustments.
For example, these two or even three paragraph has little value in
the commit message(s), move them to the comment block. The lore.kernel.org
archive will still keep that information there.

-- 
With Best Regards,
Andy Shevchenko


