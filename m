Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.217.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918452;
	b=int0n+XO02uf1kkCyRn7PbSxANfidhivNeuXIPmh0zxjmOi8L4ksHeOHKtxK9kjMVN7C
	 DlvSBqTLG9Q5yOU0ss68mcLi3sIPPslj2t6UF3KmVAJj1tgIA4XNXwW4f7ZQfyeGYFvXo
	 6wZyJRB3LszYmTnKoD5EiCL8IS1gT92ptClmyMufrg6cMROrF+YQw+d2/t4U+Rv3Pymf/
	 laqlD9X558++2mX7pptRdWYq0KO22xGTkc8dp+tGvKbA20JSIauElgkLTBtX6pnBKL+mk
	 vREFREXIroOonNCBT+DoQD1YHp2REJQS+nUyRUOL67x5LFVJoeNQM/9HJ8bGiiOgMZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=kKR1VWf/Szs72Ed0k1d6ofwddPXu0pSxeczeJ2z5jlo=;
	b=TXs6j4jqi6fLWZCyAVGY+QQ+GR+QHdcY3r90RWxrZgG/P7J3emFn9Bk9rJU7luzeYVgf
	 Is7Sq1fNqHA4fcvETn55MPNIgdkVFRcEYRchXrPATQG4qtd8GLIe4fqtKaAkJfLwdBCcY
	 nPBLUHH1KrvKf2pe0rB6lRPmrZE9IKPtjPOcnO3ysAJ5VZpZL34pcPm44JQ1z3VF+P9YJ
	 Qqe+vyh5yZBJXhsmHxZpx6lU7WaDF0zVLN4+3ZnGYEoxnGkLFGJCk5/Bsh0J1JOFdM20m
	 ZVJCi6tZINgxaBots3dyWR10x5vxPnnXPvzQ4fdTukvPk/DQcRjE0kqMC5w8f47YAnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=true.cz;
	spf=pass smtp.mailfrom=true.cz;
	arc=none smtp.remote-ip=178.217.244.18
Received: from smtp-out.xnet.cz (smtp-out.xnet.cz [178.217.244.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ED5606A32E;
	Thu, 10 Dec 2026 16:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6ED5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=true.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=true.cz
Received: from meh.true.cz (meh.true.cz [108.61.167.218])
	(Authenticated sender: petr@true.cz)
	by smtp-out.xnet.cz (Postfix) with ESMTPSA id 7721D3EA6;
	Thu, 10 Dec 2026 17:00:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=true.cz; s=xnet;
	t=1796918447; bh=kKR1VWf/Szs72Ed0k1d6ofwddPXu0pSxeczeJ2z5jlo=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=HVBjRGnOP/77FKRJwThrwPrNL+h/+LNp65pCSd7Tiv/hfEq7TADTPDrfGdmgC4dhl
	 G2cVq0TczCNCqkBwVgO9VBJZZttB39qHx6sv1/0jTrGtyf6InF/aygo8EHsVTGyVA5
	 lDtBqEuElKQoYaA6gCNrpK9x3vMHVjO/wkXtYitU=
Received: 
	by meh.true.cz (OpenSMTPD) with SMTP id 61f0511c;
	Thu, 10 Dec 2026 16:43:29 +0100 (CET)
Date: Thu, 10 Dec 2026 17:00:45 +0100
From: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Petr =?utf-8?Q?=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH v2 0/2] iio: pressure: add InvenSense ICP-20100 driver
Message-ID: <axrMrffh9KTJnG51@meh.true.cz>
Reply-To: ynezz@true.cz
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261210082543.654036-1-ynezz@true.cz>
 <axrDhpzOCwn7SSZg@ashevche-desk.local>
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
In-Reply-To: <axrDhpzOCwn7SSZg@ashevche-desk.local>

On Thu, Dec 10, 2026 at 05:21:42PM +0200, Andy Shevchenko wrote:

Hi Andy,

> Why a brand new driver?

during the initial assessment I didn't find a suitable existing driver to
extend. The closest one I looked at is ipc10100, but the two chips are quite
different.

ICP-10100 uses 16-bit commands with CRC-8 over raw I2C and non-linear OTP
compensation in software, whereas ICP-20100 is an 8-bit register-mapped part
with on-chip compensation, linear 20-bit output, and a FIFO.

Combined driver would likely just share setup and registration, but they would
still need separate initialization, measurement, conversion path, so I went
with separate driver.

Did you have another driver in mind that I might have missed?

Cheers,

Petr
