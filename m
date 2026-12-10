Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916353;
	b=cpMFFrtcGmoF2eVXBMohjGO1OOqt1fOi0TPRS5vavG3fMqCnTZAzZ8oQdFNAOecYR543
	 NdDx8j9gVm2O3g1+48IQJe34Hcrl16pti+z3+GuNKMc3WA+6J8UIeFPodV3Z0+bN0l0GZ
	 U3nEDze206zRmHOWeSS7/dcBf+PGgIDDXJNKMuxE1hDR4ByfqNEpGFMeGkgHFoBh7YKSg
	 k1bnFrktbs2Ci+8c8WvwxljsKzb7MLx3rm/VnHu+TdlvPWWTJ1xYsXya3QKqa6fQnTy5U
	 VywKv1Vtltj5a6xb8xVoMYxt0iuTdycrkktf+Q1+/gqM8Xx3AowaGWnhKfQOKjSc6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916353;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=zUSMaceZlRqrVBhErCdXEf2ETzLfRXNgjofL9Cruhw8=;
	b=cGaBkse9GFePqbgpeNENuLSx1Eok+iSDmsiy9rMorEX6qFqfP/Tum07hD7kggVgAn7cA
	 Uav3/BoqBjjEaTj12FGrzRWkAkRVt4OGN7+j1yUOYls+J8es7lS7J3cAQ3ZgzSPHLldY4
	 busgc7/b2h/2qUMt9efarCbYx/X3eXKfj/BwgcKiNYqDYqX3xhDKC9jUJO6vYZj9v8L9z
	 cvBJXNwNEQ3B+cllId7ffiBJYznZn+jv2J/z6Jo2+cD8zxj2b8Pr1BkX/L04ztu5OXX9X
	 H3+hvl7KkfxEZ+SVc3R4K3N2Bxsocu4sU0GQ6aot6upbrYCNAmHYxpRat5Z/cDAR4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K6j2shus;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBD4606A31D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 15:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K6j2shus
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796916354; x=1828452354;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=zUSMaceZlRqrVBhErCdXEf2ETzLfRXNgjofL9Cruhw8=;
  b=K6j2shusvRmKWgS1fK23NZ/NeMLyPFYfj1Y0Kp4176Djp7C0Z1JtUnqZ
   oeYfR2rqtMU6Wq5azB4Skk2aM0+0A4ELzamyEultM2F55TbgWTA6DD82e
   lHH03tYKlRtYKD4jUQ8OPqD09BHu6teggZV3yGxEEg8+9YmQxlGJSaGD6
   wX6JzshGOISmqkSXCuzxPEWHXFwGOuflqxGwvk+Ce6crHmBzMOsONVYtt
   FLAnRJ0QN6Nz137mumZZk4UN5tnnDXySDnP1mJ1rbiP59yvDsFVBewKYn
   dJvcbWLgfu/pkdtyE5E3wtaQzi53rnn4BGk2sYY2nIyn5MY0MFuAWRWRl
   A==;
X-CSE-ConnectionGUID: Y6mCAH5iQM+P1gOaCf0Hkw==
X-CSE-MsgGUID: Fn10OWAHSUKdQWKjZkFI2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5787788"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5787788"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:25:53 -0800
X-CSE-ConnectionGUID: z3O5mIxfSSOUeHPWjNJ+3g==
X-CSE-MsgGUID: tlE2+fuJSiuGZVHdUhmbhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15772729"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:25:51 -0800
Date: Thu, 10 Dec 2026 17:25:49 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 2/4] iio: potentiometer: max5481: Sort and group
 header includes
Message-ID: <axrEfX2dsyOHMTu3@ashevche-desk.local>
References: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
 <20261210-b4-max5481-cleanups-v2-2-a36d00cadf7a@gmail.com>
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
In-Reply-To: <20261210-b4-max5481-cleanups-v2-2-a36d00cadf7a@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 07:37:14AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Sort the general Linux headers alphabetically and

At the end of the day there is no such thing happened in the patch.
Always read the product of AI and evaluate yourself. Then make the
commit message and change consistent.

> move the IIO subsystem headers into a separate group below them to improve
> readability and follow kernel coding style conventions.

-- 
With Best Regards,
Andy Shevchenko


