Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317922;
	b=YNddLrACn2m86JkSq0YGQtsWLwi+3r2Knr66b7HHezPFnmu7zg0ehCaM1pi31gNxFZ8W
	 hUxEipb/MQ+KOFSB6EaioQdx6Uq6KwipqdSGXUd8B4vP7Os68uKUU/jmTSB+rWv7qxYup
	 702zRKzniOsWhBf7Prare3PHurJ9yWhR2/UbHUTRJIe3DnlkqC4GDlGWVAYDzlYBJeARN
	 l4k3PsyeR4tV/6NNKqR2J52ziTbP7IGg16M6pNUfsemvb2BAU8hjKckDEFI0EypXCYREz
	 8Wf1KEXnhj78/w/MK25KTqDwvReupI/WUdc4U5gJKspN+n91pILQag/KDoP6Alk6hew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317922;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=DgJUMgKgncRylWUkrVxqwJDgUJv8liG5he9Y2e5S3wY=;
	b=zMe7PAkf9Zmm40G4fPWeeO+HL2ArmWWvC4VOQQTyvN+TXw2SYr+h8kJ74/9vy6nORdUq
	 8tg7EoN2onho0IMPBLr/HCpiPJInHNFPHGuCDnN4M0ipPZGWoOwhjkrPTweZfw1ZE4hab
	 e3DNflmVCCmQi/ttx6cb88BCysOOWTD400NdHegH2H8ome+qc3W1jnKKGWLRBmPJRN/hc
	 NtK5umhbg/7VdPI2+JUWDc8Yb8/3YwQVcHhIB2rcYh3KQmB0jY5kGPkhzJIQZwoKFQRhX
	 MYJMfep77v3OBFwFC6eDbNz6YAaENjTzfYCo9gZIlxQZu/bYyuank6FdreebMSVk49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FBVUI6AP;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0C5606A339;
	Thu,  3 Dec 2026 17:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0C5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FBVUI6AP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317922; x=1827853922;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DgJUMgKgncRylWUkrVxqwJDgUJv8liG5he9Y2e5S3wY=;
  b=FBVUI6AP+yxbktWmBrn9CxHE4Qx87ZvkkG2LkSdhbSiKq8hrx7wLPJtg
   9iqIwr0QnOgtCoQFAnAo/EbVYa2MPULWymgDlNFLo9QJe98WUodCnG03j
   TmismqMwsffcyMfr8erAQytVdXh0ohLZ8DqSlV6B+OygfFqLh6hdy4nKg
   EMmDTfmy5zOPNqIvoxNmwtnpO/AyamfF8lbDxCW/89Ro4KSwYDUdliOjq
   gNreKaBOhcmvdE/qiq+8ddYKDpkXp0lD7MqgxeCei+b3vZVX0c4jL+14s
   +5jsD3ojNO4w63dnNeuSxeB7xoecs/ri7/2Agt+ZBtAVLcqoDWqJOkuxU
   g==;
X-CSE-ConnectionGUID: d9EZrjPxQ/eps9RSMmBumw==
X-CSE-MsgGUID: RrYmw6nqQa6waQnx1WcaBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5167839"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5167839"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:12:02 -0800
X-CSE-ConnectionGUID: 1OWng5RhRuWvxt0EDljcWg==
X-CSE-MsgGUID: YS+aMt40QHK1fh/yP2MdJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13933571"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:11:57 -0800
Date: Thu, 3 Dec 2026 19:11:55 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 06/18] iio: adc: ad4170-4: Fix voltage bias programming
Message-ID: <axGi22eXuI1Trf7d@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-6-18578ab50524@analog.com>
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
In-Reply-To: <20261203-ad419x-release-v1-6-18578ab50524@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 04:19:46PM +0100, Janani Sunil wrote:
> The adi,vbias-pins are recorded in pins_fn[] when parsing the firmware,
> but V_BIAS is only written while setting up a thermocouple with
> excitation properties. The bias is therefore never applied for other
> channels, each thermocouple write replaces the whole register so a
> later channel clears the bias of an earlier one, and a write failure is
> logged and then discarded.
> 
> Program V_BIAS once with all the listed pins after parsing them, and
> fail probe if the write fails.

...

> -	unsigned int num_exc_pins, reg_val;
> +	unsigned int num_exc_pins;
>  	struct device *dev = &st->spi->dev;
>  	u32 pins[2], exc_pins[4], exc_curs[4];
>  	bool ac_excited;

Preserve reversed xmas tree order.

...

>  	unsigned int vbias_pins[AD4170_MAX_ANALOG_PINS];
>  	struct ad4170_state *st = iio_priv(indio_dev);
>  	struct device *dev = &st->spi->dev;
> -	unsigned int num_vbias_pins;
> +	unsigned int num_vbias_pins, vbias_mask = 0;
>  	int reg_data, ret;
>  	u32 int_pin_sel;
>  	unsigned int i;

Ditto.

-- 
With Best Regards,
Andy Shevchenko


