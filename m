Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293669;
	b=OBbA7WQ1qVgYAXlMQmGLSGU8UXijBR5uKv04CH44XwJwTrOwsnMelsSqihz+cUbidied
	 JJXksVE53eeBBojjHT9t6Ajnh0oJON3DDo4Wj2G6E4mu5LFw9vDXfSZ9bchzO3k123vW3
	 uLYozFu2LB4tIh+tpg/6hcnQm2x3LOJ+0ieD9fBkKg0VLRZA26206PEsEbbSUmh9UZvfN
	 7lxVzeXpAHeItdVCEYBit/XwmSSgI2Cc6rwWxcQmvGbS99HYfzZrb/FOg2hYMS2Y6363A
	 a/tRmyBaNkziOVY6MtcYgw6cVtqBuj04R16HmFJowhdWNzB6MpBDglcyxawvdMU04xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=6gsNUikmfLm3CcTtjsJM0vRJpA+Gw8ORZXP6sHKDIzE=;
	b=RDFX52eqswjqwcmml66diLGd59bzOW3kJtew2FuRsKfmneyGUMVu5/kYCfDhXP4zXYg2
	 EHwBYo5Mxo8hbVZT9WhihiqNZlgayJsxiRwjsFThtDj8shoUaw3HCzCKwZHvApPwiMFOl
	 AUaYG81wSG7exS4Z7R+UA3Bka7Sl8YC9cnfLzFpHwf9NLzTsroSZ9IPfbBq/y3jty6Z1j
	 FTJVNmnoV9ip7Yb47nvIOTsv+Y856sJMtXNTrXwvKQWPUKcvWOIJyPd6PEZQTf7QSRBxe
	 G73dzNhnsIAPZ9ARAf+RBlcyp5O++KjAklFKWi4WQUBlPCi1Gqgji4yM94smyCOoExQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d23BnxL1;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113B8606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 10:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d23BnxL1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796293669; x=1827829669;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6gsNUikmfLm3CcTtjsJM0vRJpA+Gw8ORZXP6sHKDIzE=;
  b=d23BnxL1cq6E4M85nTvh9ZEok0gY7aME7G6Rrqqbd6zPCCPt7AKqEGN3
   63HCMPewTVTkyiU1kBiQjz0GrBjrJjitBsQodRLRj4hy8FE/h2elcy6j5
   M9gKb/mFb9wdkbgx93SMoZsoD9Y2F7ym19gcHU3hz+fb55ExQaptPQ4Fv
   27TcOB1J+idF7Xy3GcJ/TTFGl0SM7tNCrkBmg6hrn0VMUJZH8TEw7loCx
   YPEgPbxbGoHWLG6vc92gHI/XPr4dIoaTgRoTEFGODgRR2Vsgai8LfG+AZ
   PxKZ4HtGbNhfm7Uh54SDXSA5Lt+tb19UmxFsJe6C1ln/ytG0XxJ9EkgoP
   A==;
X-CSE-ConnectionGUID: Lpg6YJ6NRfadxklShf1CVw==
X-CSE-MsgGUID: tdRjBAUFQXW/7NbxZZrWsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5162581"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5162581"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:27:48 -0800
X-CSE-ConnectionGUID: PxVVeQETTLCrhni886Q/bQ==
X-CSE-MsgGUID: x140SRfnTAOc+OAwxIRa1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14019837"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:27:46 -0800
Date: Thu, 3 Dec 2026 12:27:43 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>, linux@analog.com,
	Sean Nyekjaer <sean@geanix.com>
Subject: Re: [PATCH 0/4] iio: check more register fields used as table indices
Message-ID: <axFEH-scthwv_qJN@ashevche-desk.local>
References: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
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
In-Reply-To: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 08:28:49PM +0800, Maoyi Xie wrote:
> As mentioned in the cover letter of the first series [1], a few other
> IIO drivers have the same pattern. This series adds the same kind of
> check to three of them.
> 
> Patch 2 only changes the return type of two fxls8962af helpers to int.
> Patch 3 then adds the check to one of them.
> 
> [1] https://lore.kernel.org/linux-iio/20261123135554.2983499-1-maoyixie.tju@gmail.com/

TBH, it requires precious time to check if the cases have underfilled arrays and checks
are not fully a dead code, so
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
on the assumption that it theoretically might be used.

-- 
With Best Regards,
Andy Shevchenko


