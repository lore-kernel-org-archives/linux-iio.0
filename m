Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986463;
	b=E99GPfl9MI0nWgMznIuolmmKMvvHXE8E5G4nW9RIe54hMeFHNyzwp7zot/a5xXC6GBEP
	 bMPUcVChmqIq85IkB82468ZtqQhudIP0l9RMfCTIrlk+KjDV8nXHzjwg+hNwdiRWhBKZv
	 JlqyE19k/xYiaW8YJXH46TmvrYlfivaLX/40S4A3ttzuov8XIAb9SBIwZQ9pNZXLnHlhd
	 aO5/LH5/tyBGqOIOg3NnLqXbye64arla3QhEzQeKOaCDXXtaVbnLd5BwjyoKSiQD4LQSf
	 y0hOooRVxSuor2a5ZneahTgQH2D/0f+Q+4NpCfCNtETkJj96qrYqVm7xJ+Os63psGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986463;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H2QuznYjxCwjwcPiv08Fms9V9dFOkb9PCKkong++hpw=;
	b=hyvPz4nQ6QlPvMuKeqkCFGGSSahMx3KHRhkzuzXG3UcAWnz5gPKQLyL/wcId3sHEwGoC
	 iJkActZ0V9Gw6CzAaCVMFvQrOWz941C4pebP2DpRCL3KSuDzpA9Nkg1kFL/olnZo4WheQ
	 ZYcLOm+/XlHk6KzrWmfQIAWETk8fy4ichjKD0fL7mKWszM11Jx2EWmFuzLRpt/3jtFGKz
	 B2ruwZR/a6qLGLygToMtXsiUU/jMowBkMX61MvNPdTsvLoz12VxKWYX+WkZDBYlwGAEVS
	 O92zb6YsY20jn0odGRSZOpUtQun6YTgWLnpdiSgPlfH0s7wCFxve1YdIJapnM5VrOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrD3V6zq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD7A606A31C
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrD3V6zq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6D11F00923;
	Sun, 29 Nov 2026 21:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986462;
	bh=H2QuznYjxCwjwcPiv08Fms9V9dFOkb9PCKkong++hpw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CrD3V6zqJs3bwR371ODtmBrM8AcqLyJy7lpZkAEL4ZH94GHmnr7T0rdi3W7d41k78
	 idxZj0lWs+Dg4vUdea3a1gLJVlqTUkdD/VDCsAsE/Tq25NRqMe2Kyd1DDwQlBScP7I
	 4sghwi0jnjFaFNNOM7zrUoB7Qy6TAXUXaXNo/2oao5TbQfLmsIVMm3/im1v6HUuDHT
	 3aFcuugg4kiZmA257GFp5p2RtFcQReCk70QnMEoZZXDsyv7nbDTqdez9h1CrFufOcQ
	 uH4PSTXUtEfb92gSsh+92sEBRvKjjx1Fw30a4b2Xd8IWiDJLXGQjV9URzxvRSuccvP
	 5WyFEY4zCdbLw==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:24 +0000
Subject: [PATCH 13/25] iio: magnetometer: als31300: print the regmap error
 code on read failure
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
Message-Id: <20261129-messing-fixes3323-v1-13-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1016;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=x7u0vzTAifPg+JNI8qkojd68AQLrGIZxAgLY4lmLDiI=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPaDb/2ng3xeml9B4XEhv0tVv/mNrjA1oiqc
 lk+rJSJ33eJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiKkwEACk09JCW6VVBQc3LViHUkBZidwwZGgwRmzQVNdFs/kjKi4
 C6325ta+zCXprXMmIrj2ornx2/wb4afp4iNROIsFN9SXFaIIzJlGqlSnuclELmCszweFBzhAyvr
 xVaOxVGs9RMYKUkN0dS5CIErK76Ii96sLBxHp8mR9o0zmGzCDAXTEv2KoQy/oNTC05PtKz9gkTb
 ujfWcp192TJaVIQnmEziM2Z4u4WghvYDsqxLCMANza0IzC9k3247kz98WN9itejJbZ9P2qWbswP
 lQ/WcVvrgPplv2wgsHuRcc5XVQvLbtiJIm9oHt2MviLJGHvQkz1Rkjj80orTSlNpr7qITccGN+2
 MrrGu9R1DGwo5JUbkiOmXPV7K8hrG1dEp2gClsdyBcQknP1Fmn7rS0MuuS7hGMRpePIL2RfL/3s
 JtqU8efkNlYhbGy26M4VSZOy0BpH2QW5jIXTe+WQag05DKuDD7aIcu/TnSnDQPDmKUVNObFQM2K
 0d7cZlk8tnGbUaVisXkGBnOpyuZM8VO/TcG13EnF26jxGrEHhDRX8zHzQWPwPzwBRlQsc5oTn3t
 fksMWTcfzukZ1Yp8+ICeT8flr7e8FhGcqJPnXOPHI+1eIRaZ03sS0c1+Ct7+vBr/R8WxGT7U/eK
 jmSxxvQZp4aoi6Y3Tv7698INFGrK+NBJ2mXWn+g==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The error is stored in err not ret so currently missleading value is
included in the error message.

Fixes: 3c9b6fd74188 ("iio: magnetometer: add Allegro MicroSystems ALS31300 3-D Linear Hall Effect driver")
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
Not marked for stable given trivial nature of result.
LLM found during prep of a larger series.
---
 drivers/iio/magnetometer/als31300.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/magnetometer/als31300.c b/drivers/iio/magnetometer/als31300.c
index 2a2677428ed5..038d4d3ab827 100644
--- a/drivers/iio/magnetometer/als31300.c
+++ b/drivers/iio/magnetometer/als31300.c
@@ -129,7 +129,7 @@ static int als31300_get_measure(struct als31300_data *data,
 
 	/* Bail out on regmap_bulk_read() error */
 	if (err) {
-		dev_err(data->dev, "read data failed, error %d\n", ret);
+		dev_err(data->dev, "read data failed, error %d\n", err);
 		ret = err;
 		goto out;
 	}

-- 
2.56.1

