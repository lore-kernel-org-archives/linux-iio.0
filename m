Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292250;
	b=m9YgKeCN7gej9F1mzLiWw094wNaCN70Z0b6oxrNxNR9In3SJRivhDm3pJB/ZIf87hnGw
	 OAqNfhqF8wAkr7h6l1e+4tTCWZJ5B6KjMbvIIsZCrOnvYKY78+gCM0RcUI82oSfBYBZ+r
	 ypL4ys/g3WkPo04089gnY+9Ec13WI0oz4ndRrefx2nPywMvqRheMoSPPjQDNd1inqkGH6
	 czOoIP6X3pjOnBLw3JI0Z+xAX1DOQx8LBR6aqYpI/uIrM66YC4yTeYax6zuuSTjslNG5a
	 oFxLEHy/Q4l72ChlmePdR3uxGM55jQAw+Xf7+Vj7lAJhOww0/KUtXNN3jEHWUIv0Q/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292250;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=/ZUNiLIuxeaWvh/cplUkpShXdZrH6iFfCrs15UcqXW8=;
	b=QcKXbDJMkap57VKLD7EJpxncEr3r8QKOraHZ6GrNqWKQPpht3aG7sqfHjwiis3FTv9p2
	 OHOkRu9tJBS7UJ5yHYjARILSRt9CTvWeDg2rdDq1P2hwJcO3DVTTnFTex9Xtfcv9KeZYf
	 YlAAFGDUKvG+8gUqYEDHtqonpPL6ntUxgf9DbAcXXiTlU52lTEqgHaUB5hmffQXlzxmv1
	 LbudqU5ROT2Vb2ALSK6TyTkrkaBlvUTMa9bLMppcoyP3kgwwWTYqsve4BKWXyFGYPeNIA
	 eDcBN2pTTl/oBdu3fS+h0TnisfCJmnL4IDy6JWeiuWwOqWn95yUFjRlugUP9ikMTJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MTCeKBSD;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBD6606A32C;
	Thu,  3 Dec 2026 10:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBD6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MTCeKBSD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796292251; x=1827828251;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/ZUNiLIuxeaWvh/cplUkpShXdZrH6iFfCrs15UcqXW8=;
  b=MTCeKBSDx82TeCqZXHz1DolZDNsorpwMX8ybcZqkKCLfheqFmJTCxANK
   q5IxecACH2+JGD5GoxvHh9/1jMo4LndSNW/oMzdCO4OVWNHnmtPetos9M
   hWXqcuKWeKcMWbjKtByAvgFOMPNVRXiXnKzk+4ZFoY35wgwBU5nqb/zIX
   J6ldARWTgKEo71XpIAVo20h8FwLHbQV9FxGut+IcfPBHws5ktBHvEJty8
   Ly3qtczjuI+1SoZo9NjZxVipem1esfCAImmvXVaClB5h4l2TlAKFP8k43
   inQscSzPO6z9WwW09Cyuhfafkdo9iqYAYBvx8BpYJkby10P1OAoj2FpiT
   g==;
X-CSE-ConnectionGUID: LBoJooTTSOCdtqQc44QXzA==
X-CSE-MsgGUID: H0/VXokbSM2l18OlQYL0Lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5350998"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5350998"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:04:10 -0800
X-CSE-ConnectionGUID: 1vdid3DbSI29iTVRnlWPGQ==
X-CSE-MsgGUID: NHQn9RaWS9WYQtq8ASzRTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13701746"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:04:06 -0800
Date: Thu, 3 Dec 2026 12:04:03 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: raffaele.tranfaglia@gmail.com
Cc: Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>
Subject: Re: [PATCH v3 1/3] ASoC: codecs: nau8360: set val_bits to the widest
 register size
Message-ID: <axE-k8qzXfr0lCP8@ashevche-desk.local>
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com>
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
In-Reply-To: <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Nov 29, 2026 at 12:18:05PM +0000, Raffaele Tranfaglia via B4 Relay wrote:
> 
> The regmap is configured with val_bits = 16, but the two DSP registers
> are 32 bits wide: nau8360_reg_write() sends four bytes for them, and the
> DSP messages written with snd_soc_component_write() use all 32 bits.
> 
> This works because the driver provides its own reg_read() and
> reg_write() and regmap passes the value through unmodified. As regmap is
> going to mask values to val_bits, set it to 32, the size of the widest
> register. The size of each access is still selected in the driver's
> reg_read() and reg_write().

I was asking last round (and sorry if I don't remember the answer) if we can
use val_bits == 0 in this case like other custom cases use?

-- 
With Best Regards,
Andy Shevchenko


