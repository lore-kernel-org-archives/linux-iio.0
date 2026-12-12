Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073364;
	b=VnZvGXthv4STMn3UJ3P1naAIVWlOnxVa6aTxsC2hIEwmHmxNUrWQR79Pr8UzhJcH5rcv
	 gDmsboKkPi7ub2k0j+Hp0EI4OeodbYK0EW/efLGectDrKBtM0segq1ShvcJuVNTh3tmLU
	 pbT8RVqHor/EGYA0ud9wgDjyKWDIRP0VZ+O/AiKL6Tep9MNwl1yBEPJQtE14aqqaLs+Aj
	 1R7H7HgrljtysMLlJRBFl/HDFGvqQM9OH11oWwMfvfMQmgjsJjb3Wf6SRbdlTfVFmLnn4
	 sQaGVrGaoIdVQ61I7lR6882XgsKESNQC5WBB7tdTZ+tdQR2W/Oqi+PBBigo7T/AGAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073364;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9D0QBqEe4AzY9SfHQRfx6YwmQlZAX+t8eTrOH8Xk4Yk=;
	b=GSD/+MbiNTd+t83oMDT+sHyh0mJwTymgy+6WUU49l3sb9TTGgr5WOqvntEm5alCqB5oC
	 RHRoBaRkkX+PatMFxqQZEZ1y/Sf5v4O3fhLuzeaPvndj1PBS3h15bGCowR6uHMSHrYo1r
	 4hbQtEEFXKBbTlourSKM5F7vdxPSQ6Vc9YhRzhGxzpB+hRhXLGOBR/Lh6zPkA3RSuCUiL
	 TQtqvLfCc8w0dgUX1C0z1Rt9ovzZNc4emRAduKek8y0YVAeyl88Vi/xkxMsOsLYX0AqVo
	 qP1ceBJVw/hncW/0qucM2qBueoxhCSJpHIcJe67Be/QyApKZLInYALfyHzbxaTdxoWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cQ4rYTJl;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6258C606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 11:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6258C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cQ4rYTJl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797073364; x=1828609364;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9D0QBqEe4AzY9SfHQRfx6YwmQlZAX+t8eTrOH8Xk4Yk=;
  b=cQ4rYTJlcf+4GQBcx+NXrcCL698rlFZdh/EftNKtVbQOdRQAUQeLaBNi
   8/NQmlCKZUYMfBb/nUHtvDoCc7/ZSLgG7YfzxCuT6uvtw7O9nJciBFg+u
   Uj6slYsTP0tLA51pcmDIWDpHINvzduxC5ABLue/1GRQkQf90Oey0NUPZc
   gt1u+I85YX7CTEl5vIB01hvO3Z/rZNFIJXh4rrrqt9A51ikbigwBbV8XQ
   0HLewetVrvy5lO1zO3LrZp4xNdPWKH96aCsupjHDuKdpyeR1JGIz+m0xB
   ZpEAIJckpqZ20eMoPs6PdUwUUlCp6XP8JahppK0damu4Zer7qOsZ6h+Nu
   w==;
X-CSE-ConnectionGUID: Em8gK+B8QIm7FZ7R3WmWHA==
X-CSE-MsgGUID: BkaHtk8OTueHmNon1FiqaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6009431"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6009431"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:02:44 -0800
X-CSE-ConnectionGUID: vS1PHksnRBaq2EQgHRfCYg==
X-CSE-MsgGUID: KrfqnGC4STqP1IIsGcnuEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16102641"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:02:41 -0800
Date: Sat, 12 Dec 2026 13:02:38 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: maoyixie.tju@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: magnetometer: hmc5843: use FIELD_GET() and
 FIELD_PREP()
Message-ID: <ax0pzu0Gs0HeUYT7@ashevche-desk.local>
References: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
 <20261212-hmc5843-rate-mask-v2-2-bbe4785cff0a@gmail.com>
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
In-Reply-To: <20261212-hmc5843-rate-mask-v2-2-bbe4785cff0a@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 04:31:21PM +0800, Maoyi Xie via B4 Relay wrote:
> 
> Use FIELD_GET() and FIELD_PREP() with the existing masks in place of
> the open-coded shifts. Drop the two offset macros, which are then
> unused.
> 
> No functional change intended.

Since you started cleaning up this, consider the following changes:
- hmc5843_wait_measurement() to use regmap_read_poll_timeout()
- Use guard()() from cleanup.h
- fixing the mess in the headers (sorting, following IWYU)
- use sysfs_emit_at() instead of respective s*printf() calls
  (or maybe it should be converted to read_avail?)
- full conversion to devm

-- 
With Best Regards,
Andy Shevchenko


