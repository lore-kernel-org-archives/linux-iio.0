Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954293;
	b=EsCUJWig7t2NlF8GTTBn9n9yPgG6PRD2V2gt3UqnemF5A1kCa0v5gQ7Ot7IcEMEEs3E3
	 cyflin4UgQ4sm+2QLOE+yaM4ukRO+Kj5BuNJK7La2AFFxu8/JJB+GWNmAUXQZpzpKvSAZ
	 jIEEB3KwWnr4BKbyXvWdzbnXsoQhN5eag159wJA/bBP1GVBm+UrQHcyQEVl1N8hThXeVn
	 kL02D1X2+UXwlscZQOjkLmo1XUE0uMATgaIoc9X78PVAr8qTxcjKSkzfX1Y3zClQHaytb
	 Zhy+oUyz3bshxg/WHfvtzWGInFCqavIv8eaa3xQWnDutBL4v/LlZ7MfkZhA0fdX7cvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954293;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=VGNIjFVGmCvYqlL8lkgfOeiRvtE6oGV8Y8JIl38ryIc=;
	b=H1OGBHM6QBxBRMgZbpjpsDRAFNc/26qEVK78qLareDSjZGCFBoPeVzBVjqZSn488afeD
	 is7e0TciPPqdFrZJBAMauqKDUM8VW7JZu3rwnh4hg9hEFBd0tvbnC/ZT7o6Y6MBL6unKE
	 XKtm5Cn4M/rNUgg8PLsz2E30T2LaBbQByZ6fyaZ51l3+OYhwliO+rtfXxc04+L+CMPSoD
	 yFpLD8yM5lB+tvVqcDskCa+9ts1DUAhMjsoYExA0IWYnAYARfj7sj5PaCYsm4DHXHHRRn
	 eIhET+hVXhA+VZ3yzfe3aFbIsnODXvee9ql01Qth4aoKhHDB5TzNKHCdPhXkyrpdSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="X/4ORcBz";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F80606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 15:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X/4ORcBz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797954294; x=1829490294;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VGNIjFVGmCvYqlL8lkgfOeiRvtE6oGV8Y8JIl38ryIc=;
  b=X/4ORcBztP6EZYyRomU2nhbWX1llrcto8zISNkI1UsmiD2mLaOtRm9E6
   uSfFKWfHJEDBDTk0atHCeKs56L5lDzghRtsR2LbxCWk9Gf4LyhNp8DIT1
   /RgB+6Kvh9S73RFEgtH20pr+/p/0ENu0BlpHfbqlQb7fZ80Uh1zJhY9AS
   nTCqrHFBIwqeJ0PTaHdhjja4a98eLonzin2EsSXXD1IRQxrlGWp41VtJh
   rpPE1DXrbFbMlf+I+D4nDs9jbYu8eXwiNOeegbmPMbGLAZSE4BLYIMjT9
   UuPyJAdqiJ8QrIB1pVGZuOcALJyRrIe3vdJOlvNe9Q/Qtz0C3btANmWLr
   w==;
X-CSE-ConnectionGUID: FHHeaIhmTkGv44JmoVmC/A==
X-CSE-MsgGUID: 4IRhO4ZhTJiEkdyVYz89cw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7036911"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7036911"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:44:53 -0800
X-CSE-ConnectionGUID: grvQc1w/T5GmnuTh2vOgmQ==
X-CSE-MsgGUID: RoriNHC5RFWDScFzgU3b/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18849402"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:44:51 -0800
Date: Tue, 22 Dec 2026 17:44:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>, Crt Mori <cmo@melexis.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 1/2] iio: temperature: mlx90632: Reject zero emissivity
Message-ID: <ayqa8CvXqEIDRbc4@ashevche-desk.local>
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
 <20261221-kbug-l2491-v3-1-b059ea89621c@illinois.edu>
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
In-Reply-To: <20261221-kbug-l2491-v3-1-b059ea89621c@illinois.edu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 04:42:49PM -0600, Weidong Wang via B4 Relay wrote:
> 
> mlx90632_write_raw() accepts emissivity values below 0.001, which are
> stored as 0. The object temperature calculation then divides by a
> value proportional to the emissivity, so the next object temperature
> read triggers a divide by zero and an oops.
> 
> Reject emissivity values that would be stored as 0, and return -ERANGE
> for positive out-of-range values.

...

> +		/* Accept only positive values */
> +		if (val < 0 || val2 < 0)
>  			return -EINVAL;
> +
> +		/* Confirm we are within 0.001 and 1.0 */
> +		if (val > 1 || (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))

Now you can use just 'val2 > 0' instead of 'val2 != 0'. It makes line shorter
by one character.

> +			return -ERANGE;

-- 
With Best Regards,
Andy Shevchenko


