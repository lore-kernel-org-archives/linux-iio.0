Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986450;
	b=wEOs8fdzhvwziWLjfSxzY5lJz789oV5CWDSwHxMiXamyGuaArOB3f8e3p6vEW2mFovWQ
	 6DBgHJJdFvLufSXZQsdbbxvmRtWpajNuKu3VH7qHSZlqOlcbozW/6C9Piciy/cNprVK1M
	 DAS7A/w8HU1iHT6cj/bH3I57+v8aIzbJcROrNP4mim5awjXxwx6noh/+VquxNruxP6IU7
	 5LYdsoiSnbO9mUy18YDE9dBg2ejO5IXQQa8f9wP6h/9K1K1Gax3dehoN361eygaD7Q2Aj
	 A6Fef70KGkt3sCw6zrRS8iy0ujD9SLJywX+OX7rvlK/dkIyst+GK1zC/XSj710n9dpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986450;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tj2+W972Nc/nd0HlP5RdGeIIjXC9iFgYQewoj2ItE3Y=;
	b=RM+grVGGMNCSFS23VtfhDwpX+/48BDU7yOiZAuvuMOVHCR3QmIpEWGymLwwyW1JluraG
	 5blrw86E0/vOTh6bSuUg7gp586my2p3whLNHgP6iECpq+oZoglKzqKWy4+7EihvKv4Us5
	 6erGmixfqJy0AJyb+QVrtpJN3xM0LcHUg8DsqX7i9DeBhX/unG5PWvDJnTjallVRcU8Pw
	 SuTKTYJzOnlDI0T7rHOR9Wl2FlRwV8wq5hPPkO1DrQeocTNf7QjcJfvPM8XfiSXc9SdYL
	 Q+EF7KKZioWvftq8eOpQgHXKk762trL6TnuLluef7J0sHcAikyQ+1Ovvi0J6x1xm9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSJha0MZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78C8606A31C;
	Sun, 29 Nov 2026 21:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSJha0MZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DFD41F008A0;
	Sun, 29 Nov 2026 21:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986449;
	bh=tj2+W972Nc/nd0HlP5RdGeIIjXC9iFgYQewoj2ItE3Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WSJha0MZOFRCBYFfsFYRg/uqO7ffu2L1ObESrRpljgRFS+I5du96VzjEuA8sCmGk7
	 vPqd+ck5gncb8NByJMQ+zEzpKnAGyIClzitYw8fTkLBSNzwzfarsI1Q1gir8hrzT94
	 EX/WQYmhsAHVIN1odVTMa8vla2WBuXH6eDEKtNdLA0+dHxPw6Aukk8ePbQaXXcpzSU
	 Mw35PK7R66Fuy0uuxrby/PNG1Fobxtxxv2lE9jGberU9Ave3SAzPRL0un8klJwSGpj
	 r7HLuIurtMhFW9xWUUBerh1jUvvzOH+5d6LOR1FUkl4x6crCEt8r27MJDG6wIprr66
	 CkwE7koyVDDIg==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:20 +0000
Subject: [PATCH 09/25] iio: adc: ti-ads8688: fix the endianness in the
 channel description
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-messing-fixes3323-v1-9-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=885;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=eJnnfN8GyZN3Rrmpe8Dbt8fwwqEIa7irxiWYBB5/WrQ=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPa24M6ep5HJo09yCLkdEVUx+OQ4M+OeAQlc
 6fNHV8S6YaJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiNivD/0fD2GXkz37KmisCLA+JjmLnEbJlJzYWIkaPaSxqXfZRAZ
 WlKCl925VemNf4+5dDmtBagAOg+R0RkgAz8Fw2lPjeagD7MqMGmhG6W9t3rVN0uXcaXmF6dkkoO
 Rqv8jdzlCvEfNEQQCZv3eMCdBKoUM9OfGBAOl7Ob0u54PslBQnDswXBy6dxV+g1sgOIOd4gGjmy
 WK0a6hz22ou0qHJ8GIEosaEWA5giyjKyGdly+A6CMi67Y/+y423X0WzPMgMzUuxX0WzscCdX5cZ
 Rv0VmRL2DQMyi37e/7oTtLW94teoaaC5pykD2gxNT59fvQrGtVHr7tIgWgMrWfZVCH1xvD3cG2i
 qa9uPDWOtNx1hU7Ktk0ykey3zkk2zD03u/h2VA5iOrHQ1Q5mUwyZ6qdH0jbXAcPBXcVP/u8hZXb
 ARsD1+6EMhMNV4Ecz4y9bt6TZvUjUqTX1QjOct+9dfpJo2lvzsK3GOFXmJBbrJ3SNJLgijQEpmP
 zbVphGaEu1h3fV5FLZag+OU97Gm3gucx08lTE/DBC8CdC+dl1rFADX9ZUTezqnkrigfApR62xzG
 2p4pKouQ4mPhA4YiAzdW9T8a+c45g0wDgK5qNVs7OPyoiiUNAgYyW+FmLaKPbv9XVSJeMVH8ffM
 EDFcYtqeMNpjnn4Mpk/94J5BOH63sg7H+Sj4JXg==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The buffer is filled using ads8688_read() which converts the sample to CPU
endianness.  Hence the scan_type is incorrect and userspace will flip the
ordering on little endian systems.

Fixes: 2a86487786b5 ("iio: adc: ti-ads8688: add trigger and buffer support")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/adc/ti-ads8688.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads8688.c b/drivers/iio/adc/ti-ads8688.c
index 1e51cc7853b7..a85a6bec17d4 100644
--- a/drivers/iio/adc/ti-ads8688.c
+++ b/drivers/iio/adc/ti-ads8688.c
@@ -133,7 +133,7 @@ static const int ads8688_offset_avail[] = {
 		.sign = 'u',					\
 		.realbits = 16,					\
 		.storagebits = 16,				\
-		.endianness = IIO_BE,				\
+		.endianness = IIO_CPU,				\
 	},							\
 }
 

-- 
2.56.1

