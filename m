Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986498;
	b=pC3M6HYX3Ce2GjrnqxRAnz9KKayfvzaO8r3MuvgrMmttJ5H7Gb21E4OLjSOwN7ojVQ8U
	 7CoCy7mtISvlEfLLmSb4N4m6B/WkiUMdF1OGxJBJAB8vOO6nFHssqvE2CSUJ2JG/97/9h
	 fBkeSsK4OUH6ko6BAbgQDHWRRtKAbc444yz9U1EJ1vHNh3KE+hnOOfkVN/cps75vg85oQ
	 M66ppzmU3GOkV29puQ9v6sRS2uihuijq5JAB/rma9eILtX1+zU0Uo/sLtQlgP44lKrSlH
	 yRJTJeTAY+hrCb058gqPseo7bYp2AjezRI7npP2OdGi4CiaRwqHy2Ptl7ynrDLtF+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986498;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z94GiViZ7XdDC6tVqjVJBGxRwyvjKaIk0ab1Ho+ye9o=;
	b=z/5VSfUzvwahJ7SLNaiSFvmAep5dWpqNdF0RZ2hjBVRCfXFpnMtnLkqWmwYWLDaRCzm8
	 IOwDJlzI8zz21z2f/v85FZrOzQVAya5dNiu7IhECh5vS4bhyAF6cYJgFRi3mdpOUC1g4d
	 Ly6EYSwWbMCmeblQ+ghrJijwOpU8wYFAhtIS6meHpJDW9jDUGVgTKEMEvPl/PpgkDevHH
	 X5ycKEQNqw59TPrEHKmkyPrGPUecYegJn62ojwmcCNZYTtQpE59r7MTtBJw5lzKQZqIM4
	 4U9b2exEO0NAT9wtdUbQcy6kEuWQpJZgHFNIiVA9h1/MiJQ3jTp4ZggYJ84TvM0mC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2TH8902;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFA2606A31C
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2TH8902
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93B0C1F00919;
	Sun, 29 Nov 2026 21:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986497;
	bh=z94GiViZ7XdDC6tVqjVJBGxRwyvjKaIk0ab1Ho+ye9o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V2TH8902sOtZmH8UPc5wRwd/IqJGYQwQOVTkiZka82/Uv7/eqvGJRYNTWPdxTeGzP
	 JO+MxNeixvHKSnI1FboyDoxlchpsw95JBgf/0NnYNk2FbUBknLDgNsYQCz714h6yuX
	 tPlWCNkXP4Uk1r3Qiix7BJa8pgkY/NbgAqEd5KTWMrJ1/F/lO8bqWZmUYWkey5ap56
	 F6AP+xBYvZDzzvBd3dSFv2M4aY+2AmZm448cdMiW24N1TIgsQNVdpq7Wq2L+YBpNUr
	 7WzE86+i1CFT1bPhagnv2cuFQ7pjeUMg+ZSbBFONg/fdU86H288bHZ55PZSFcSW/fy
	 JEH/MX2l9An+g==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:36 +0000
Subject: [PATCH 25/25] iio: magnetometer: bmc150_magn: claim direct mode
 for raw reads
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
Message-Id: <20261129-messing-fixes3323-v1-25-f01aa73aa628@oss.qualcomm.com>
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
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1383;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=tdT5sFkEdokgwc5+MXiko+NCtiHysSF2RzuGO5Ma4sQ=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPcbOJ+6DPmh33mAZ2shM6rz6q54L1ujb8vF
 DIX7Gp2DRmJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT3BEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiOk6D/9BVSB0ud10NqS6A/QxhUIa5rFyLAVKhCJOvRsGgkuw13h
 b4dSLlIOWq+ZR6e84CaiBeaorjX/ZDnpSCT9M0FSVP9YBRXvozul8btsCTjL4gLdphfmBv41VyD
 YsK9yOoYDY2rDLhS1zWZw5tl5GYMjsiMP4Miwjy6JOB4ZxvuEZA0YsbY+4iJ9IZnmehsh6rEVmj
 ZQVdbcdxhpaAocEY+DpR6M0xrE9UZb+A3jdhs4Fxvm05Lh0BUfK8hzgeQjtw3xn0xhG4+QksOxn
 oJ3iYKUiQs4F2CjZEVYWVBC8zFuSFTqqN3xPrU8n1HwdfE3zkWXwx15Gy+BDesvUZeovZw56qPM
 hWQNv6SFxeVq+2PKH4aE3zOkvEjoWWp2OOtDLQLAoARKRSuuGYkKWowp2uK4ufm7gcDRJsoot0R
 bmDi9cZw+4pkDbloE5GOflQX4jddKoLzH+O7muEfayoe8/aAhiihy3w1oaAuU5rIUboOwADbaEy
 oQef+pVi2P/wFk9AjGzySU8NlXf4M86K8Wtb9MVaCkp/mdT7spcrUDddCsBL7y6QxCZcBbQNW5M
 TEdxd8J6g7+ciLBMsjuS7qSZ0lRMcRD7n1CEJ+gf/f9dYz1j0EZtMr8NEJ1StKIsOgqhIon/Y4I
 e1MWfxXyaMcq4o5PtKlEzs4YDB0wunY7+312xqQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

read_raw() checks iio_buffer_enabled() to refuse raw reads whilst the
buffer is in use, but nothing stops the buffer being enabled between
that check and the read. A raw read can then power down the device via
runtime PM and race with the trigger handler. Claim direct mode instead,
so that the buffer cannot be enabled until the read has finished.

No fixes tag here as whilst the code is intended to prevent this
race, it is not clear if it is necessary rather than simply desirable
to reduce interference with buffered capture.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
Found during an LLM assisted significant rework. Much more cleanup
will follow as part of that series.
---
 drivers/iio/magnetometer/bmc150_magn.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/magnetometer/bmc150_magn.c b/drivers/iio/magnetometer/bmc150_magn.c
index 16b5c2451728..aec4b0a6f9ea 100644
--- a/drivers/iio/magnetometer/bmc150_magn.c
+++ b/drivers/iio/magnetometer/bmc150_magn.c
@@ -462,7 +462,8 @@ static int bmc150_magn_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW: {
-		if (iio_buffer_enabled(indio_dev))
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
 			return -EBUSY;
 
 		guard(mutex)(&data->mutex);

-- 
2.56.1

