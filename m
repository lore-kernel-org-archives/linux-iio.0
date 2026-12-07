Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682622;
	b=yJ38tA0IVBodZR5c+4a6xC0d4x2JYm60DYADQyXJz0881gcuq7XLi4Hu2PMnP69zLfsA
	 1Sj4A28KtcCnpvMEa5Hmsp3WwGlWnSTpMC/qcFskZYvLeRMNKboN/dvtClRP55fxyQWIm
	 jFvPUx4rauaM2/koPzSnyWbHNM6g5faCm5Ezz2pBg8sKZTozmNfYC3kKvJAcuXGpfD3IL
	 WfJ6qmK9RnwI8TNFt81Gk0B88capgWXea9mZAbUfYiDpzaBfLBnAl4pA8WsY/Ldwr2/PC
	 1Ui2P5ZOTaKimh4ymUuOLMYZrrjO5SN9PaX3b9dj7LaLuk3h2olb1gHrPCimilfLBzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=vbRHtEGevAmpVh7c8Ut0rh7UtJaLqBiOSpcIJ1S4J+c=;
	b=gqsRzqp1+DgHPHCx/2wqrPbavQdOC0Nt8DmyJsjvwOsVCN6YU1K3RAvrwFAzoQwZIaJU
	 XTnlRjjLvcAc0RYuBwP6RtgXwjgE+IwzfKrDrwhiqUbwHADljUcAj0anb1xzdu7qPaquz
	 RGtFdl1UDoLmXRScad1fzKEsE0gYyuyH8N5Ma/s4IKyCJqQM0auf97XumjJdMlnsamVYd
	 X7hnCojLrmNeFCDgVh+a6lvN8hyuGvXLjtOQX4R31Qpc3YgjPC3k/1Cu02Ym7rXeTdj6n
	 hjEi1F1qMUxaUbOGdx9G4lspgAWrO7FCBG5I1dCMZWdqcdzxSNinCtmMH/m3dmgzHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aFgF64ud;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282BE606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 22:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aFgF64ud
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796682622; x=1828218622;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vbRHtEGevAmpVh7c8Ut0rh7UtJaLqBiOSpcIJ1S4J+c=;
  b=aFgF64udvNJi7LvcNmuKIgO+f+/461e10XIOI7x8vRBrI8RRhM7iDKNA
   ILGH2R85yP8z2dVxz/eOFKoTb0id6vtddlrml2s0lTEb6YcQdYB+t2NEp
   HY7hLu4Tm1kN+Z4YIkY0qAOY2GqTUYtOciUp9jtxXTEXTLJ3X4tb6etfy
   M/2XQHQE3Cq30k472j978YMgfJwRCQx/ZDaYT/jBqCYH7hkNKar4MrypH
   bs3aH+V21iX/8pPr67bFb1BO40bwm02rOPnwijtQ/Gtu1JGk+ssKWzz2r
   rJTRaaox0m17ra1oIGURbHlGzk/pIpNEyg++PY40rvhu2dOGemVmtVxa/
   Q==;
X-CSE-ConnectionGUID: KfhVx0NFQkWAXwMvuJNVhw==
X-CSE-MsgGUID: j/l2hTcdSxeGUmCTa2EEQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5511986"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5511986"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:30:21 -0800
X-CSE-ConnectionGUID: U4zPS/vfTBWUgCPpG0OYuA==
X-CSE-MsgGUID: EFdWteGVTa6e0uQmEUwf8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15408014"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:30:19 -0800
Date: Tue, 8 Dec 2026 00:30:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Leonard Crestez <cdleonard@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 1/2] iio: pressure: hp206c: Drop the unofficial ACPI ID
Message-ID: <axczeUBFZV3gY0dA@ashevche-desk.local>
References: <20261207-kbug-l2432-v2-0-bc28f39879f9@illinois.edu>
 <20261207-kbug-l2432-v2-1-bc28f39879f9@illinois.edu>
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
In-Reply-To: <20261207-kbug-l2432-v2-1-bc28f39879f9@illinois.edu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:15:49PM -0600, Weidong Wang via B4 Relay wrote:
> The driver matches the ACPI ID HOP206C, added together with the driver.
> "HOP" is not a registered ACPI or PNP vendor ID, and no device with this
> ID is known.
> 
> Binding through it would also oops: probe takes the IIO device name
> from the I2C id table entry, and an ACPI-enumerated client matches no
> entry, so i2c_client_get_device_id() returns NULL.
> 
> Drop the ACPI ID. The device can still be instantiated by its I2C name.

> Found by a static analysis tool.

Not really. With that being dropped,

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


