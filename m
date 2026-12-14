Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246036;
	b=yNziUdaBBR8h/qtDKrMJrDHcZ6dDmsRWxZ2VuO6yJYXq9SwZryamiQQmM3ByUQCkClee
	 ptwqvQp7sY1pEbekNTowClr+V0BGRVMc/PHgad4QQkt99VtZZjAHHPaW6a0KWOquWKWRg
	 3QC+MX8iV9MGzl8k7Ht5oU7JOVNXCBiZIL6AJU9Qp/oMFKnYTE1h2uGbdsELLtXR8whTh
	 ceBX4PeQ1gy60KgflcMy1A5BixXkR6fVw2WqFJgSEbPlGTXVVgvJith1Xe4QJCkz6kQzI
	 2M1dhfNcIch14j5cPt/tGA7zQw8MxEOuDI6ZYlYrlDBohIPyzT+w5ln22blB+GpS53Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246036;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=BFYpFM6NAlFFLn9WES9gxYv93H3M9zF3odFnMnNNg/o=;
	b=uZTqttYwgAHS/JkqAXP8xGCe/bQwfK7dAnziNTQ3ljSm4vo1gLOS5e3Jm1ha44iyyCCP
	 +hWH8NMx5UbkFRNhvOKJz2w55TIaJU49aeCbq/LqZZmQVQm7ELHe2xaDHenyN+9MJDhDI
	 RbXPyp1Bui96xcjpfuLVCA6/zHDobHCGe7iO75ODrl32PlHCdR+X6blRrL1c88vfaHPAQ
	 yV79FKnJRFZa+h5p5vk6+0SinQw/2j0EzlVnZK+kqBRVqIEBPBzzlQwDWbK/GIl0aTVsv
	 QackkIaErnwIftQ9Kds3SjKVzQLwZ6r2e68YydRfe1jcETRfKoD6n/XIulzhWs4FPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OuqkWp83;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8830A606A681
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 11:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8830A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OuqkWp83
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246036; x=1828782036;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BFYpFM6NAlFFLn9WES9gxYv93H3M9zF3odFnMnNNg/o=;
  b=OuqkWp83buAuOJpjZRBQJo90uBhwNAyzsSqU+0iPnXSBuav6BZH5o3yo
   JukpDFJSo4714eKEd8hVCt8qCf4NQeLybp4pMZfp3pSMkD+c3za2Ml3Bz
   ocA6fSG4P0wuB7UH1V1dzXoryFugqrNOQlJs4W/LtdSyWAIK8SKZJTihC
   0fpc8CUEsNQJWHduONMUxy4BF1H8HwfzhRiQEpeZ2WzBHaxyyE7AcEbns
   YQECdisXRVqURhpThtKqCxZgRivAf5CtxnbmUBcUU1b3othxQQfsQ1fYo
   Am91HTPkANcazG82mOPryO1fcaDzn7iJm28qzYjQ3HAYG+Y4GMjIn6Bnd
   Q==;
X-CSE-ConnectionGUID: hYJAsR1XTkmr/+UVLCD8Fw==
X-CSE-MsgGUID: yHbZIBrVTUinyRx77QTMbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6190654"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6190654"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:00:35 -0800
X-CSE-ConnectionGUID: Ol8ZRFMHTv+p14d6MuV4Qg==
X-CSE-MsgGUID: pIMakPK/S52YHhdDBS9vKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18251352"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:00:31 -0800
Date: Mon, 14 Dec 2026 13:00:29 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>, Crt Mori <cmo@melexis.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: temperature: mlx90635: Reject zero emissivity
Message-ID: <ax_MTZf4NJZXLF-N@ashevche-desk.local>
References: <20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu>
 <20261213-kbug-l2491-v2-2-2f19634095d2@illinois.edu>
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
In-Reply-To: <20261213-kbug-l2491-v2-2-2f19634095d2@illinois.edu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 06:20:01PM -0600, Weidong Wang via B4 Relay wrote:
> 
> mlx90635_write_raw() accepts emissivity values below 0.001, which are
> stored as 0. The object temperature calculation then divides by a value
> proportional to the emissivity, so the next object temperature read
> triggers a divide by zero and an oops.
> 
> Reject emissivity values that would be stored as 0.

Same comments as per previous patch.

-- 
With Best Regards,
Andy Shevchenko


