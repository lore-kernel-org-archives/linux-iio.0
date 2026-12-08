Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756752;
	b=tn2GquTD136cS8Y0i+CKKAXavUjpboPji6dyS8yMNiJeUbbTgXJvy/Xtce6+hqA50yX4
	 jA27+wsj52RjfW0qgMVJjE88ygaqTSNsNS6IBa9umL2DY3wiCa+kIS8Ueg2GyJ+cNp1cX
	 q3GLjOJZKy0iOS69nWQwJ6eK3y0zv8vPXAiDT3mHGh97PvcewOwqQaqUCCe6G9SGR0Ou/
	 GlhC8qlQZnC7jBHrYv4QIWC2ZQvq3jGSaFU5f317WFhLOw8P2vA7rwSXdF6jH8wW0nIEF
	 vwuSbuUO5agNtvGIUjitF8pUxC4N/XSNd2PABGi9dpuqR0w2mivBS+otC0QgWfsrHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756752;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VGznpEIOsmhtGDxXs8ajJggDG8L7xK02NfEf5+21e6Q=;
	b=gBQcyp17mUZoWT3vIJ64KPMvC2l/9pbatqNStT/COTdQKOi2brwMx1H4epqjQI/LsOQV
	 wCbQ6k7iy6BCSpm4Xf1M013DBXyQO3YxWujdr+6F5Wo2An1zwzfEBCzuuSTWILMkhr/lq
	 OYiB8maJ08MwD+Gw+TkWF7opBc1EexzuImTQDyGj6MBgeI+Uklf4OAyqf7U0TnVYSS906
	 K7DkTTKIhTkcylDi0BXOX3hsBSa3yQPoofh93dGqRgPLYKv/g+YtmghIhVf36+4Vc5wT8
	 F1gkafHhK5iYGefJ10ZslkZMKPYaadWHqjVVhN84OT/W1nw6P0ITOM/c/MAHKM5lRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbsknzbF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D854606A31D;
	Tue,  8 Dec 2026 19:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbsknzbF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169C51F0092B;
	Tue,  8 Dec 2026 19:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756752;
	bh=VGznpEIOsmhtGDxXs8ajJggDG8L7xK02NfEf5+21e6Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QbsknzbFvBjckdlka+belqqb5SjrKKAl0Vgq3Wt5PYxFxsk/WuuhkXhefiYwuKdg3
	 ReeJnTfCKeBb+YZH0tiqvFy/LP/nSPgMomJCVtqUWjG5XOwHKBo5Y7CHDsFWxY6ONX
	 7aE1RBOq+jzDdzrZdD2JDGx6TFD2HjIi7777r6lUamJNT9uWNthtnhqb9o8pBh+9sn
	 MFIMuL0B31h/0VIO7a2t5CnYSBFSNaIah9kuyUOrFXX3kc4P+XzUXSQ/rTJKqmlcYY
	 w2wHWtDBHM6hvTFhxdPLiTZ3Ynod+YUXSyi7sdetCddboXJ+2ztGy3Enx/zRZvwEb5
	 ZpCzj5tVvwMBw==
Date: Tue, 8 Dec 2026 13:05:50 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	linux@analog.com
Subject: Re: [PATCH v2 05/11] dt-bindings: iio: adc: add AD7793 and similar
 ADCs
Message-ID: <179675675013.1892221.6768055484052163654.robh@kernel.org>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-5-0fd64abe73f4@analog.com>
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
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-5-0fd64abe73f4@analog.com>


On Wed, 02 Dec 2026 17:05:37 +0000, Nuno Sá wrote:
> Add a binding for the AD7785, AD7792, AD7793, AD7794, AD7795, AD7796,
> AD7797, AD7798 and AD7799 low power sigma-delta ADCs. The driver has
> supported these parts for a long time, but only through platform data.
> 
> The ADC reference is described by which supplies are present: REFIN
> (REFIN1 on the AD7794/AD7795), then REFIN2, and otherwise the internal
> 1.17 V reference. In the same way, an external clock on the CLK pin is
> used if one is given, and the internal 64 kHz clock otherwise.
> 
> The remaining properties describe how the analog front end is wired:
> whether the source impedance is low enough for the inputs to be used
> unbuffered, unipolar or bipolar coding, the bias voltage generator and
> the excitation current sources.
> 
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Nuno Sá <nuno.sa@analog.com>
> ---
>  .../devicetree/bindings/iio/adc/adi,ad7793.yaml    | 228 +++++++++++++++++++++
>  MAINTAINERS                                        |  10 +
>  2 files changed, 238 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

