Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604994;
	b=TFCsz/DeprdkJwX82m/MIQwbLsg/8zg8/l+6j2wocMJ6RQok3jt3AlDlgqc/zUr7n9XJ
	 L14Y0rRROC+SO08/UyrAWpbnw5kI6vvnduyvreOYZ9owzUCMxsZS2q1kLkeUbs5J3iECy
	 Pb52DQw+CF6P2Wer9CO+ZmO53dytmWmrbKae4ooIWfA8sdUeJ4L7PFmGD1WOhOJl82jSN
	 ocrE579yj72Yxn+4kOrHHRKpYAXBRVsq6qy8j/AzCpExB9uUZ8p05+/0vD7ZRUkK71+xl
	 RYmHa1+fsGMyq/LdA9EJoq3gdAm2A1xmrix2IDSGsjgPTbeP4Z2lUyKKlnBuFoXnGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604994;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8k7n/ozshZb8ndqwW7+Yv4c9EbrOz/QHFS8m+idpxyg=;
	b=sn5COaMv59vF9ew+3SSHduc07S+/0luu6b3vCE5xYMauwnIptCY3oQARn71dSkid/+l/
	 nk9R+j6DmXiisuOPQOfjyUSjXljGGKFphFY4oVdTmoH9d+UriAeTIiR1IZ+jsOwv24rcC
	 cyeYUUXytv1dc2NNIbHJbDuVDssPscJ9uPsjFkLl7PMe7ypeqHCSjxiXwHPG9yHu6ye+7
	 1XNmvKZfCWimqOKc2vgq+AO1m3icwUTtnF48NmvU1nLs/MLLTF4VlTheV06SIJ41RJguD
	 QN0OqSJWscVJ/k4zCJYtv4uevGAucZiA8VRqC1onVnq/iLVxxVI0B+m0Fa+hncTj+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePzI0cy8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0540606A32D;
	Fri, 18 Dec 2026 14:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePzI0cy8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F5F1F000DB;
	Fri, 18 Dec 2026 14:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604994;
	bh=8k7n/ozshZb8ndqwW7+Yv4c9EbrOz/QHFS8m+idpxyg=;
	h=From:Date:Subject:To:Cc;
	b=ePzI0cy8dMDXqKrUhMcNKjjNTCni4O40sr9hvel/ybqG7hCUdQsqY94CYuourfG8E
	 a/l6vRGOXM7iEanCNjx6dWFUsNKs4AlCun57aoskmpAhdtvpd3Z4ppnGcb9gNhgQ9W
	 GshtwfsVnsxK4I57eFjMMWsgMTVKrw24kItbI7lBk2t4WoD+X1vGjdOr9J9Vk1r3uu
	 pyrN5epE3G5tClBy6SzFqqRVAdiouE17c4i7C8kkGfIj6G2tEUVvWwQOs4jY66yz/M
	 tK5PTmwChnI4npuBWMi4phdJKGrG4G7KntYue8JF3jx64nY2wfgnSpRZMaSFuR+aB8
	 0RbJkW76Bxz9g==
From: Joshua Crofts <crofts@kernel.org>
Date: Fri, 18 Dec 2026 15:43:09 +0100
Subject: [PATCH] iio: proximity: aw96103: fix firmware memory leak on
 allocation failure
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
Message-Id: <20261218-aw96103-memleak-fix-v1-1-ace5188c4b0a@kernel.org>
X-B4-Tracking: v=1; b=H4sIAHxGJWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3cRySzNDA2Pd3NTcnNTEbN20zApds5S0xBRjY4Pk5BQTJaDOgqJ
 UoDDY1OhYCL+4NCkrNbkEZJRSbS0AZP2fE3cAAAA=
X-Change-ID: 20261218-aw96103-memleak-fix-6dfad330ccd4
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, shuaijie wang <wangshuaijie@awinic.com>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
 stable@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797604992; l=1656;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=sMOa7RnXqB1KYscb+dKgoVtT8Nmf0O4Hqf8koUHl6k8=;
 b=KsPmU8FT72LjsZJplWsclVIVMLFMwk5b/MIeyGWyP0lbGnygL9Q3PxFxkX5DAiysnRPV+2J3M
 nPvxaE6n32RBWp/bql3A7BYobqR7xrPgrKHCOu8sbgwFNWznUz/K2vj
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

If kzalloc() fails in aw96103_cfg_all_loaded(), the function returns
-ENOMEM before calling release_firmware(), leaking the firmware object.

Move release_firmware() to aw96103_cfg_update() so the firmware is
always released regardless of whether loading succeeds or fails.

Fixes: 07b241262dca ("iio: proximity: aw96103: Add support for aw96103/aw96105 proximity sensor")
Cc: stable@vger.kernel.org
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/iio/proximity/aw96103.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/proximity/aw96103.c b/drivers/iio/proximity/aw96103.c
index 2ab92fac9a0e..ca155a69cfe2 100644
--- a/drivers/iio/proximity/aw96103.c
+++ b/drivers/iio/proximity/aw96103.c
@@ -585,7 +585,6 @@ static int aw96103_cfg_all_loaded(const struct firmware *cont,
 
 	aw_bin->len = cont->size;
 	memcpy(aw_bin->data, cont->data, cont->size);
-	release_firmware(cont);
 	ret = aw96103_parsing_bin_file(aw_bin);
 	if (ret)
 		return ret;
@@ -601,10 +600,12 @@ static void aw96103_cfg_update(const struct firmware *fw, void *data)
 	if (fw && fw->data) {
 		ret = aw96103_cfg_all_loaded(fw, aw96103);
 	} else {
-		release_firmware(fw);
 		dev_warn(aw96103->dev, "No firmware, using the default configuration\n");
 		ret = -ENOENT;
 	}
+
+	release_firmware(fw);
+
 	/*
 	 * If loading the register configuration file fails,
 	 * load the default register configuration in the driver to

---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261218-aw96103-memleak-fix-6dfad330ccd4

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

