Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813842;
	b=ltKFGntqs9934ZXhrdpazrkrtqkiwcHkC8mi+VtJjq6uyal2GVRxway7f1SG/GYlxBQe
	 1ijsOgUXC54KNLBfDNz5N6JUah7jN41BXrQy5JQXaSFhGn0A9mRVGTMIR65URFBWDLeEI
	 VJIf7dcjn/g6Wc/DerLENQ3CgjDuQ7O7FAC8XwquFqk9C3oe3wDwUSyubT4QrbVSXppwu
	 hZDnErym05Niw4dER/6p7Bk+1ihxoZ17RwTppvIlQZUZ7Cj+c3DqeAWqLXWixd9PjIaqg
	 OhuHnFK3h6ACwHEuAv+76E25iJvr6u/UgUo64RSZCUPdJmI2fuNyptWfvmWSUxQoo2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813842;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=FULjuoHRDyQ3iKGi4k8cMWIcQN4RoTMPuyJ9lMfkGvo=;
	b=ag/k2PtOpOl7iR+WoxQymG1qfWUIVYmj7uBpUntj0Z2sTtQFmuqodE52qrv7/nXD1J+t
	 ZEZk32D/oCNqWriMmedNyDz5kbSNDdZd3VSP+X9G7godhILUAfJ3czNOeXxoju00lg6Ig
	 2ozhwYNeLPkH8Gbnqi4ZYJF9QeyMzBVtoUYKSYssOIzGaahoOU6VyC96coKcbLUxsczJA
	 98ygg6ocqU9F2ThO+H2ryOvvIygUZT/ofBlsGa+ywef8ZExA0d1GKXy6DaN9x4UsYjokW
	 exP/V34PkWJe3JH3ze22vzZxjsfPZO6P30G94pT5Ie3GiMWhkFB/ErroDkgrV7zH1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CNgAc7Ov;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9EB606A336
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 10:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CNgAc7Ov
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813842; x=1828349842;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=FULjuoHRDyQ3iKGi4k8cMWIcQN4RoTMPuyJ9lMfkGvo=;
  b=CNgAc7OvfEmLm9hOZ+EoUbDehF9st9pLnvvy/POWlkssZ9v0GBbLwnS0
   +LfQf1TQYIECbrAkRhmCTNZFK7WurRNsmyVIidkqsSFoKpuK2YGyTSX7Y
   eXtrQlDSGNCzaQ05RuFAMo0NRQVVuE2KxJII71yS0jsL3z6aVk99oEDCY
   TnlQX7ZwR/PFd/1ho7yRqRBouQUO6RMfOVWE98sKweEpisktgPlm+bau7
   sEqw4g8SoJef1GKJVlF9dwWPE3OQDxx5nrc48ZUpwqJn2Xyb4j2Bia2t4
   GP0/mEBVB1wbhLKIMAPbLSND/qEhX1GyBnEWSYKfCAsjgjqDRMf25VQGa
   g==;
X-CSE-ConnectionGUID: gTUhLa7gRyGhGBubNHjLrA==
X-CSE-MsgGUID: Zq+bpSK4QtmEnulLlubkBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5682381"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5682381"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:57:21 -0800
X-CSE-ConnectionGUID: HWuxlg4SQJml0HoTkAArPQ==
X-CSE-MsgGUID: ln49RPqbTn2DyTFguGiJCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15569691"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:57:20 -0800
Date: Wed, 9 Dec 2026 12:57:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 0/3] iio: potentiometer: max5481: Fix concurrency and
 firmware match handling
Message-ID: <axk0DXm7xtjEEHq7@ashevche-desk.local>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:45:27AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> This series fix a DMA buffer race, guards against a NULL spi_device_id
> lookup, and updates managed cleanup registration in the MAX5481 driver.
> 
> Changes were found with code inspection and compile-tested with W=1 on
> x86_64 (no physical hardware available for runtime testing).

I think you need take your time to understand what you are doing here.
Each of patches 2 & 3 has questionable outcome, if not regressions.

-- 
With Best Regards,
Andy Shevchenko


