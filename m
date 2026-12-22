Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939446;
	b=jwp+Paj15EBcLvbjHmCu4FgFT3xbofyDrj47+dhiHT9jyTHQ++2KVJBAQ9QPtdWIWN0R
	 u3lFv1ydGS8zrpOouS4TfGecZLC3oDGhH+6yantoupMlCu3HQqcLUAZjIDBl3xwRbGrZU
	 +rZIWbLY3yq60FLK2LiNB7FkKrFgst0BxQMpAb3zOg2TUfGSstR5WxqwA21E5ma9hIzIG
	 JZ+T2BryR4feZjCNPif1CYliLdKE8an3X3MpnnsAr/SDFVnF4A03JTBTynyhGFX7dzncN
	 /xvxQgFIZ4nH4kJ5e/+kpp7EMd5MtCdNmUyvWWnxSbpFc4bJH0zmv4o/egFNT5SVDTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939446;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uwZAuE3xMazfsLyKq18gZp7PBgLIBuEYAMmHRxoUURM=;
	b=BJQRaoQtEPhrGuzo1Vhtp+K5ZovMo460YoixhEAnOF/pmrsL6p6Oaox41wYLa6MgskiG
	 YI3IgXU4bchJp7+kbnjA/89U1huwjsaxo4MhH8e96QHR+lSAVkHfO/pPtXDfYJWG/b1sv
	 YmtW42rTTol18ijdctJoO2qJ6GUE5se+lr/QcPaUeZqlNCaCQ7AiHvovuHHY9FYZGyLRV
	 5t4hzX4IT8VoWLNSUuis39155VTO+Tum6pNNjaCs1fEaLxO6O45MzAxCYmHdbjcSBoZo3
	 EwMQc4t9vD6mEDqYTxRM/aCivbYx8Vrk6unTrec8FVJVpAF1/IHAIjqrsYT1KXfsQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUwRf43T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF882606A692;
	Tue, 22 Dec 2026 11:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUwRf43T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D49A1F000D9;
	Tue, 22 Dec 2026 11:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939446;
	bh=uwZAuE3xMazfsLyKq18gZp7PBgLIBuEYAMmHRxoUURM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aUwRf43T/swmmYDDvY3wdCnHMbBFK3vSnlkALJcjYbpWEour5AaaJuRk+YHIP/c3Q
	 m4icnXsnlFyUSCial737Y/IVabglq8jVN7RLObGAiK0ZlupPGPeUes5frXgHM4nxwQ
	 86zk8puvTbgoK+upAIP/CmzoAiyf36xkmP5roshZkRLrwN9q3vSrXNRJ00chuq/CWF
	 HcBac7HBLQJCHI3k9XpF6nTlYGQFZ3aCjoPW4tikO8iU2KBr8q1FoMax/Su02Fr3tk
	 lDRAdJSh1FeCodEl58+Vv4Pr780O3E9rKAPwuUErtN2GwJ4Qqvrt98f7l7PqaUl0RX
	 vP7P5qeUQxKQA==
Date: Tue, 22 Dec 2026 12:37:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Philip <dieselnutjob@tuxtab.com>
Cc: Andy Shevchenko <andy@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Airlie <airlied@gmail.com>, David Lechner <dlechner@baylibre.com>, 
	Heiko Stuebner <heiko@sntech.de>, Jagan Teki <jagan@edgeble.ai>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Rob Herring <robh@kernel.org>, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH RESEND 1/7] dt-bindings: vendor-prefixes: Add Higole
Message-ID: <20261222-notorious-handsome-monkey-1dad22@quoll>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
 <20261220223720.483103-2-dieselnutjob@tuxtab.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220223720.483103-2-dieselnutjob@tuxtab.com>

On Sun, Dec 20, 2026 at 10:37:14PM +0000, Philip wrote:
> Add the vendor prefix for Higole, maker of the F8R tablet.
> 
> Written with the help of an AI assistant (Claude); reviewed and tested
> on the hardware by the submitter.
> 
> Signed-off-by: Philip <dieselnutjob@tuxtab.com>

We cannot take anonymous patches.  We need known identity. Please use
full name or get your identity known, e.g. signed key.

Best regards,
Krzysztof

