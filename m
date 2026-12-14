Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221514;
	b=p5qXLujbLw2WWPdvnbxttzyYcpKxQjse0ql4EVtIRjjW4wTLiFkrW8m66rhNcZkvnfUo
	 1KpuLx87WtDdMP4uJmZYjWb/NKoO6ln8LvhdWAKNXS6TemA/QLq21oVtTvO6SdcnFJQfC
	 cSMKyLyJCA4xgQZwjixbyHnl3idRGZm/AFjigmqB6oLVEqCq7qodXHEg+h//Z7c67E4Mo
	 KJAN+UxCNSnUocByU9hu5HBo5uP8G2Tdq6zIuFbbs8fr6RDwgxqt1cADQ8v8LBefpfGvJ
	 VDy/1LGVNXdSYAQDFhyoQr8CCGBFcki36cVZ5Mz07TkcpvlrzZtA/3v5i/W7/KjR9zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221514;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uUIYqaXlhYYib/o0iL5IOriTXyQgFsysY7HPIsR497s=;
	b=iE6gyY3VgSh1tnd5glC9mBB1IeeS5dWqvoOvlR5xxVofN8MaeKC5TAqwC290Ary8kSbo
	 AAP13/B5kQ4KPSWR4tdIr1KFYW9W8gTrEaAkcWdcXFNKDinhrFM0iuNsN8RQ+/f9Qik2+
	 tblqSMkD/h+bzk2p1jHUHlodSI1hbJYcnRUv+wlpgRpHzgn/ERQeJDEVqAxmnFL3dP5C2
	 mE+h29TmgZfMEXgMU1jRt0N/wMFYBS9dso1KOfYaOqur9e/guAfHxLufrqVEy8+V8N8fG
	 1bmSqXo6n77wPjUeOdGkYG9yZvm18VXR/ezeKhSnUPv+2UN8ufPIq6p89mXsRec53Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjEOq8B9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C307606A31D;
	Mon, 14 Dec 2026 04:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjEOq8B9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465621F01563;
	Mon, 14 Dec 2026 04:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221514;
	bh=uUIYqaXlhYYib/o0iL5IOriTXyQgFsysY7HPIsR497s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HjEOq8B9lSiZyETadZ3zV0tcL65/Bl8QhwjitKqi8EF20kzcKw848KVwaXsgGbjfM
	 7n6e3I74X3U3OsmozSwcD7r2qh52d0MXRtp6+4bbHJKOwS512Ta+oLbsbDZF6fcYUH
	 zG0ZDGpiV6zbjgjYpi7J2hAf/OySnh7SNfDTMIpeZa+1FXFz4ulTJn2YXfPraEuyam
	 6Gsff3UKsk/7kHo1Nhe8IEZXouMGtQC+2PPQ/+/Z6b0xddshyq+f4XCadYRKWimc56
	 U1zu1gN2BVwJH7hJcPEIqRTS2UWS+vsRduPMgosJevlEjcQuUNvGRnfLNnwf9K/hm6
	 AjQsMALeAbDng==
Date: Mon, 14 Dec 2026 04:11:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: rodrigo.alencar@analog.com, George Mois <george.mois@analog.com>,
 linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 01/11] dt-bindings: iio: frequency: add adi,admv1355
Message-ID: <20261214041146.48b5f226@jic23-hlaptop>
In-Reply-To: <20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
	<20261207-admv1355-driver-v1-1-4d025b50725c@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

> +  clocks:
> +    description:
> +      LO input clock. The clock rate must represent the actual frequency at
> +      the LO input pin. If the clock source is divided before reaching the
> +      device, the divider should be modeled with a fixed-factor-clock node.
> +      When absent, the LO input is driven by a source that is not described
> +      as a clock, and its frequency is provided by other means.
Other means?  How?

> +    maxItems: 1
> +
> +  clock-names:
> +    items:
> +      - const: lo-input
