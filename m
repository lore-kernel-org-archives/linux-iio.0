Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445335;
	b=CrhvKJ0FOwlsHhToshHVH7YlIBTkRfKAkDhuCm+9FoLNNyHpCQ14I+lFNTcUO6N2ikSo
	 T9LLMpB5r/v98gj87ZJQTWl2JA16tIiA6gYtO8wI78EaWhJb2Cz+TGxWCO5NSva6064DF
	 ieVkuGkGzFViNNYzKw3FiawEHtkFa2YlSUeRBKy4LzpebdHKEv4jedEN8p0pR7XiFvz0O
	 lZVwWHv4+ivzHzrm8vmTGYh5fsDw4jKKAw8cwmF2yyAhSRpZ7YBMkoAIpApf+kzraRc3s
	 ipyOw3tkTBWuayBp3WmN7BMz5tY06/1J4oLWiYjjUDn844VZ0Um/PomcaQy5C5dwknw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445335;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Vi9ILWT2NaMcCiUdn5dvA4dbFZFyGAoXRPcSLnNfMN4=;
	b=tQHz71uBdS7QzXOJCzN6VbJQBLroCAC/SGT6eHiIWEZ8WOhmDIxXL3epN1MW/NTKfijF
	 SaV5Vdy7QslbhKxZ/vE7NSyIkffGnsIrQDB35y8m1i5jkkcrh1eekePGDWMHQIz37eTvE
	 rzV67mA8BApc8CmcWyvbPcmo3GYU1vBy2WF2TgAoPZG66kher0gmAI/pEq+3OOWPWZwVm
	 gkGLtgx1HKm9+n3CBr5uv8FNeU1tKx+BZ9ImbnBJOG/r35VD54KuUORbZnB0qODmuhpqF
	 OALL8Fz2c7+6vCygKTSWa9ifQ+QPba8qjwhheTuD7/h110kFeA3q0B5VVs/xqu4nfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmdSwTin;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69986606A321
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 18:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69986606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmdSwTin
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797445336; x=1828981336;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Vi9ILWT2NaMcCiUdn5dvA4dbFZFyGAoXRPcSLnNfMN4=;
  b=QmdSwTinrqhH1FkW9TjDbC/ZG+PZs/eu5YdHkgJPzAbkR+TxiJ5JMpbF
   ln3Dhx8tCCfHaGJtMXmq6uUbALTCT9PH1NzLNWrwGCzHId6nfl/PPGmHA
   GwxhVvk6dLKwc+yIZ9trJbAHgVUy/Ss460PI1r3NBCY4EHZbwzI36Y4Vv
   y7KY63Ay78lJnLajPUqU5Du5h0vVsFRwUOxtWBhV0aN2Iv2VKJXbff5O3
   g6k0ryy23r6sBJp9HqL3EQctAqdNnt3qx5Ucjr75FASAx9KdljOFOfTeP
   im9mxZodyK8xm3Uj+MsTI/usdF3ehFF3dRdfntIphJLMJVyHEvxI9tQaY
   A==;
X-CSE-ConnectionGUID: 21qrFhDjTReuA21jBte61w==
X-CSE-MsgGUID: acB1o65bT0OfvUmKc9xBeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6548815"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6548815"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:22:16 -0800
X-CSE-ConnectionGUID: 5WnhxCmcQW6/L7hZDdZF0w==
X-CSE-MsgGUID: DstLqWrsRmmEiXBIFqHEyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17530640"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:22:13 -0800
Date: Wed, 16 Dec 2026 20:22:11 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH RFC 1/4] iio: core: add mount matrix helpers
Message-ID: <ayLW0xAOm4nqRHwI@ashevche-desk.local>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
 <20261216-rfc-iio-core-mount-matrix-v1-1-6401b319bd8e@linux.dev>
 <ayHoe5XV6sFd3xJq@ashevche-desk.local>
 <99e329561fadcb965fa99b200a592ff54d3ef279@linux.dev>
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
In-Reply-To: <99e329561fadcb965fa99b200a592ff54d3ef279@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 04:41:11PM +0000, Siratul Islam wrote:
> December 16, 2026 at 7:25 AM, "Andy Shevchenko" <andriy.shevchenko@intel.com> wrote:

...

> > > +EXPORT_SYMBOL_GPL(iio_register_mount_matrix_from_fw);
> > > 
> > Is it namespaced? Perhaps it should, if not.
> It's not. The other mount matrix helper functions around it are not
> namespaced either.  Should it(or them) be namespaced?

Yes, please. We are slowly moving towards namespaced exports as many APIs in
IIO already follow.

-- 
With Best Regards,
Andy Shevchenko


