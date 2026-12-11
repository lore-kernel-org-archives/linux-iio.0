Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024077;
	b=JK4s84m24p8dCI9e+9q+ie15uq0AgNnE6ZUd3VNtxr9RmvCT9whUjIOr0Gw+sCA/xx3P
	 KoZH0+RXaY7urToVhZMuq5Wo74W8rNdHHEGqvfvAGSppQefDfGPt3bfp3qA0KCpfo9Zo6
	 kFGTES1i973Y9tv0pMJH2dCjgH6tpURkLSIKP+5dDg6Ts1HpDuLZgrJhgqYoqVi+yI44j
	 19pJ+utFNJ9mHtKGUasIt8gcc6OYUTx484KC6idRKSWdDHjumzD8Pod0ExGd0L96H28bB
	 AoiJgquuL6H0Wogr1DlhXRnVTybJ/W4zAVi8Ti3teuXNJr1i8xBkzG6O9IK5ozYej5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024077;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=qKp5hJMgKq259iTjSvlnKdglgbSCtC4x6loPwZZt1Aw=;
	b=d71blpFTSfnV3nDZyv86ViJHOimzjseqMHVFLKcWnWmLf5f2IzpEuqj/46gsD8KHzPTS
	 dOrUxFGgF1RkmhVhxvA/Ft3aHfs4NOMPsUBbeF3acOpCq3ba/NGl6678RFPOtFav2eD7g
	 sC4x5azz6wS71JbrSogfddTXIo51P0R3qM8kGy3NuVl+ZXVaqw6eB6twaSWZEmuIAzzma
	 ht0TuCJYtLvoodgbNu0GMRa6vNf9Gc1kmsB43h5qOuS9mt/KP/Gs8DUjAOD1QPQL/juAQ
	 iqTGMZmfK7YZVUCdLP+gbtxtW0NJfuoLunDIdHbnmkGZGy9rjdCvbftxVfX5KKoUMsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jTTdhkRd;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A33606A31A;
	Fri, 11 Dec 2026 21:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jTTdhkRd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797024077; x=1828560077;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qKp5hJMgKq259iTjSvlnKdglgbSCtC4x6loPwZZt1Aw=;
  b=jTTdhkRdCxSUKQUYCbLkSOsCW0ddamXBu1kzIP8Olbk57pWnr6ofIQGG
   7lv5CoLcUGnRvw0lHn7xulRWqm4WCbvG/mNiMbWVB1pyNytXcwtWxR+PX
   d1c7hJ4lsNZk82pb4hHyX+OUa6QzTp1BpaDxpAFNz9kixqQqBAAb6KwVF
   MJFOwyg9hMaLRM8aKhyjzNayBD5yKL/QM42r4zHIqD+3Li6jEpjzvQU+m
   +fu01wRNP4uingNMDDdFdTxjxnowU+CcrKD0bPcfcTvXHloTq8BQBV296
   XJTHNY3LmZjKOqaRJS4kXEqSeauN4GCuwnQi5W9fqN7vmLjpmvkEbnBWl
   w==;
X-CSE-ConnectionGUID: PfBXX9/fT3SXOEb8VVHKcA==
X-CSE-MsgGUID: A+t7iOLLRoSrXRiO+bOEwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6066546"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6066546"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:21:17 -0800
X-CSE-ConnectionGUID: 2r5l6ZMXS6y4i+5VfG/iyg==
X-CSE-MsgGUID: AqFoyU2zSk6CTxvafYmuYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16521120"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:21:15 -0800
Date: Fri, 11 Dec 2026 23:21:12 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: temperature: tmp006: fix out-of-bounds read of
 sampling_frequency
Message-ID: <axxpSMcGI6vtRIHQ@ashevche-desk.local>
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

Same issue with the commit message.

Also, why is this being a separate series?  It seems most of the patches you
sent are related by addressing the same problem (or almost the same), no?

-- 
With Best Regards,
Andy Shevchenko


