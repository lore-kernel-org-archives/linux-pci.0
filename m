Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130317;
	b=AfPSwykcSP8QPwHzHovfkWZle38W7eKOZznrrEp2tXD0kyzGNnb6iFnzaz2/DxR3+MIE
	 HYb8RDUEwqkS4/GoSXSJ1edyh3xvwShmoYAgXjszl0QdYj94HNc+ZDImB3dOt9YakDs86
	 GednGR7OUe7G4k02wiUzEt4Vu6Kd7Q6gA7sOpLm8pFoynGMS6MzGUePH6rqnhc+St4DE+
	 F7qr3iMQGh2Iq07Hgs13Ovs//++XaVP8m0PDpOD9SQj1hnhb9K3mHtNiRWtokhFzb8MyQ
	 2FHTCX9GByqpbomx+FyTQA43DSg2ALzTPhXcPN6TP6gJJCntdBQlOHPAmf1cvHbF4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UaqiQcjyNR0c8uMztiYZ76EbStZOpu5DRMqGEt3FstI=;
	b=s+gim1REVgi0FKAblodZNhu58AmS+nj+v5yLKh5hLW78DE+G0RQv7G4wWAcMxDiufOB2
	 BsUdlQJPiny+3ArzVLqvGjRbZSpp61JI/tp8VujepKiNqkansqS+VC8E8suEUOc2Xv+0z
	 6Qx3+EX4oJEvYNP6FLbZ60fGKAmO8fMwT0D8+kuhlrPoUOZS1oW4sYHz+2Lf2Wh+Wq9nt
	 NIWgOEGPVBdmXBhSwuOcT6UyY1q5R4HzEur2MtUzXVPNjggDNMW7JNvjE5GgP518jqsFC
	 RUFU3OVzkPwyZXlXYc2qBrLvJQt3/GXE4HTui/rArjrcU5qkAU3/tyn/eSWgcapBuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cn8cza9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BEE606A325
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 13:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cn8cza9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00331F00897;
	Tue,  1 Dec 2026 13:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130317;
	bh=UaqiQcjyNR0c8uMztiYZ76EbStZOpu5DRMqGEt3FstI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cn8cza9HOrh/j7vLgTFx/t4zY+lzshaVJLgYMIXUiD5g5h11oqiqPaHcMxmMvthrY
	 68qX9V8Eg1l2KtFfT4gAuNyE1RoIwCzJHFDdxlScjLT0VPifFPCMGb7Xeg79FnzblR
	 ijxuS5Z7AuJfJAp48EX7uNwXfLbELQisOJ/5LIraRSuFFUr6EELnnYH92SZT01RlO6
	 2+Zzg+0X25zbGmJb9BAJ8PfJn8tGlN9nPR/n2WC+FfIQaAFmx1yckfmep5li6NqnPC
	 lxq17fb4yLuvBVr401EYw9WIhTRX9fL9ITG/Qr5NmN7P17wB+A4HtxiHt8d9QRVh6/
	 gCUCq7OA/6qkQ==
Message-ID: <sashiko-outbox-243332@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] arm64: dts: qcom: Add PCIe support for Nord
 GearVM platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com>
References: <20261201-nord-pcie-fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 13:05:16 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-nord-pcie-=
fw-dt-v2-0-fde9a08b1385@oss.qualcomm.com
