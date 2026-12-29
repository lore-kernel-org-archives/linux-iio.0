Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546425;
	b=yH0wA5TjgE2G1CrBWMz151LToAD1TcBiQiw7u66T+OHa/+didSAkY2oqTeXKK3fa3KGU
	 gphGhjOrj79jjQjCgkiHPL7BxOJ+DyyT8RuUi9v8jArOkkIK97aqln+3VWi8eyvycnQcb
	 ujgHbEGyTyZVdHedVTMfIfhJsRTyp4XdYtt08NZt4srpOwPhAotEM+dRPIWK4IixWhBJg
	 lIh9jaD1GZEpbkSDts/mge6Tr2bILn8TII50wX1LfxJloLWrYLqb2znSiLsFxzDX7jZUp
	 om0Dk+0PyknJUbepwxoAGkZ1XkJBPtqtlPN0pWhXYKirAETbTal8a+FaUOMlJWezTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546425;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=xF5wO1MyHnagArEVp589Arxv/Y0mJYbVA5gdryf1ra4=;
	b=0YCYVe0nEhyJ25KFZtuzZEJnxqmZVWVZikdhwyjAdpg/L/YCqGslPn2h9BWALUeBi23c
	 KX1LbCfXmVyuHjwMXwxt4gmzMNWIwiTJLsBwuHFBlrOfLnWLtdVzSg+UAji12CbNYu/QG
	 hQoX94+Eb61FNUUGUtRsvvL90vVjSYBrqOEaFFASdWXtTaH4JPcpOL31jQgyC5qsL4VZJ
	 I1AgNMjuQD0WB8FX+2zPVmsATGRMkLB4lf53TbaEwe+Z35mZQ0dRZI2oLMMKb56MHgpoY
	 f2Cf/ju/beNkoi8WxA9N1s8H1N6BlghBms0Py3v/EsvPkYLO0woXNFmX1pLWhVb4Onw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RABENcMi;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5C4606A31F;
	Tue, 29 Dec 2026 12:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RABENcMi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798546425; x=1830082425;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xF5wO1MyHnagArEVp589Arxv/Y0mJYbVA5gdryf1ra4=;
  b=RABENcMipR8KXm69VACdxu0VNHklciz1CRQkrU0yiv3QqWEqKKe3N119
   AsFF12P/P2NT16QEGM9mUp3ZH+Ci8Wrho/xpyzU/QolbhGhpQ5TGk0X05
   7AK0g3ZSLQvc0uxZpycRWcDuMQA2kI7m0wdAmew36JrnTIilPVD3Vq5Ja
   /qM1ZhM3ekt69Hts7QzlH0Tx9YNbdP+7G8R3gvifgDGpogB/NIw83IVNH
   mqFVu5Y/iW1dCif37Il26MyQBTiCVNUz8JoKaHkf+JBE0WuaXU9yZZCIY
   JyA5THclpMKecUkR4UMpaVI15ZmNTy+53nHz//bgWdHgepZeaNEJ9Osux
   w==;
X-CSE-ConnectionGUID: ut5eHdRbRQSd3XjHE5KkLA==
X-CSE-MsgGUID: vHiRo6zHQse6Bl76ynQYlg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7363667"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7363667"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:13:44 -0800
X-CSE-ConnectionGUID: HP2F46QPSpyI964brmOIdw==
X-CSE-MsgGUID: wy/GkucESwC74RpNNe9uOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22400741"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 04:13:41 -0800
Date: Tue, 29 Dec 2026 14:13:38 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "Tsao, Bruce" <Bruce.Tsao@analog.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	"Hennerich, Michael" <Michael.Hennerich@analog.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	"Sa, Nuno" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	linux <linux@analog.com>
Subject: Re: [PATCH v2 2/4] iio: dac: ad5758: add chip_info
Message-ID: <azOj8u9aw9cu1GUP@ashevche-desk.local>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-2-d4ec64d1431c@analog.com>
 <ayewFRGLFZkoKcdq@ashevche-desk.local>
 <DS2PR03MB8418A9A20ADE5F36464DDDDBFB25A@DS2PR03MB8418.namprd03.prod.outlook.com>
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
In-Reply-To: <DS2PR03MB8418A9A20ADE5F36464DDDDBFB25A@DS2PR03MB8418.namprd03.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 25, 2026 at 10:32:53AM +0000, Tsao, Bruce wrote:
> On Sun, Dec 20, 2026 at 12:38:13PM +0200, Andy Shevchenko wrote:
> > From the code I would name it 'needs_crc' and invert the conditionals,
> > so it will be like
> >
> >         if (st->chip->needs_crc) {
> >                 ret = ad5758_crc_disable(st);
> 
> Hi Andy,
> 
> Thanks for the review. One question on this comment before I send v3, so
> that I get it right.
> 
> The driver only disables the CRC on the AD5758. The AD5413 keeps the CRC
> enabled and every frame carries a CRC-8. The code reads:
> 
>         if (!st->chip->uses_crc) {
>                 ret = ad5758_crc_disable(st);
> 
> With the name needs_crc and the conditional inverted as in your example,
> the AD5413, which does need the CRC, would be the device that disables it.
> So I am not sure what you intended. Which of these do you prefer?
> 
> 1. Keep uses_crc and "if (!st->chip->uses_crc)".
> 2. Rename it to needs_crc and keep "if (!st->chip->needs_crc)".
> 3. A flag with the opposite meaning, for example one that says that the
>    CRC has to be disabled, used as "if (st->chip->crc_disable)".
> 
> I will follow whichever you pick.

Hmm... Indeed, the needs_crc is incorrect in this case. Perhaps better name
would be has_crc and use negative conditional as you started with.

-- 
With Best Regards,
Andy Shevchenko


