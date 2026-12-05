Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491515;
	b=eniu/12CYmT1+RtglMylsBgjk6tSYCaUUzzlx4IFEQvc5izF5EgQikfIjVBNZJ45E9zK
	 zok4qhr+jU8EohQGEIbbGjaKOogpK9ZctvMxkqyOFY2O46JPK+sbvs+ByoVXWTGksfzFI
	 SLRsV+ZGxRcV4ocl6OrwysaU36KYQ+w99rYGXyxrN5mxevrUzZVBa9oJcXXyEXHOcAXQV
	 DaKHtilJqOBxAipN7NZlQf2OsjS3zW6dXC92ro2/nvUdanuw3AE7F7x25lRlG78c5kNap
	 sue9sLbyGNLfizaXagoIxtHkeSIz4ok81b5a7cKri8L5Zt7E9vGD76fy1I11W1XyRNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491515;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4fufsDQ1xvC3zbg+yGa1jsAS5bqwuf7ZledZ5/n7XQo=;
	b=E6aIhxIs+cEGJgBdrMxv29FMe6weAYxIG7uxAES7Ft0ArZVlQA2m7EVkiPcMYBiOpXu7
	 2GFuLejBYFcoonnqUSY5Gw1FUQZnwa16rUsKIsViUc9p5elHIwnnZCSDnL6GTo0EtPDCQ
	 YeVHbK1xzhTjUcC1JV9opOqlAQ3wm1Sv3iYVqacW3/XAUb3xwCJinAO5Gkk9bgdJ4ASyO
	 auCEaP5nbF0vKD6V9ZP6Mb1nqJZHwUBgniILEXILi5s7mE+2WKAXFZLUEGaG+ailwYr8n
	 sIHjrH2knxrhjwIwiRYItGODVPwVzGKHQIp9CYHAvxrMtNqI70YfpI24t71fXGym2bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6hjFoP7;
	arc=none smtp.remote-ip=91.218.175.196
Received: from mta0.migadu.com (out-196.mta0.migadu.com [91.218.175.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F34E606A332
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 17:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F34E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6hjFoP7
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4fufsDQ1xvC3zbg+yGa1jsAS5bqwuf7ZledZ5/n7XQo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491511; v=1; x=1797096311;
 b=w6hjFoP7ucyukwRP0Qmgx3KwSj56u3pO4/4EMMjT5/XGeZ1Ea4ZkSbFRu9es4yGBXkLrTxkJ
 zwy01kH/44bf2qmBZjZa24RXYgVZ4FxZbQZGnpAQd3+PvEPOv9PSLGc//5ocTLX9LBA8FKRPP96
 4cloEMCDkXz6zQfaNM0rTLG8=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a745f4f3c09128e;
	Sat, 05 Dec 2026 17:25:08 +0000
X-Mizu-Trace-ID: 3a745f4f3c09128e
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno Sá <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>,
 Joshua Crofts <crofts@kernel.org>, Markus Probst <markus.probst@posteo.de>,
 Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
 linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
Message-ID: <1796491506619.881647aa7cfb4cd9911375a2c6afa7c4@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:25:08 +0000

Reviewed-by: Igor Korotin <igor.korotin@linux.dev>

Igor
