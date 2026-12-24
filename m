Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105620;
	b=Ic6rJi4GpquS1058UL3JzohWTfRF7YyTMf4bnZww+Ihic2fIUCh7o2SG/X+nZyQtVTST
	 R8sY7ivuMim/6tLoRMsg2XMqMV1etXyGk40NPm9Z6ue1cPgOmmI1L/PRVL/9538r+Pjy8
	 X8ReamBTbNqykXm82Lwz29m3MDgB1Y7J9w0okRt0MRxrkd4gv8cDdgF0PcGOUrSrmZGEy
	 84Diz7MDU+0ZCoql/5cHcDAeh0P/eD+PIcIk+eoz4XJOBHxXgT5Y3pWt6U/nZINV3pu22
	 /HWXR+KHCOZLpb9pIvqjVxUpyDX7rQp1CiSMvKtsK4e8GQHjH8zrOLY0/9YY6qKu0eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2ixxno/mYCLoc2oEz+gzgXYQTFOjGMLEO3iGUaV/rGk=;
	b=3QCQ+Woyay0JwACSiaI0qhFjzifG0YdhaJ15D0JpcKaPJWku2XB9F7A/2XDDG6VtkzVV
	 /UDRi4JIHOFitydxb4FWIbOuDRx5ok/iUyCLKZtqh7T4pyP+UT49eBsREFn7UB2oCO6h1
	 iTzaA4EABfW119bQ75y312rk34ZVbHbjRE+Xmqrpz1xKUoRjDfuNOj/iGkRJ55Snb6Hkx
	 ch0xK52YJfVeAPv1PU+wdRc38jnnwDvAapm/838mVxw7SACd7epJvAVYe/HzL0P46NEUd
	 5I+oSNSsLEFgReb8Uiz+b8poYvk6RwzA8tIRhz1Y958VqN6cdI4O4yDTSUo1mozazJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3J0qvn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2734606A322
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 09:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3J0qvn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C90A1F000DB;
	Thu, 24 Dec 2026 09:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105620;
	bh=2ixxno/mYCLoc2oEz+gzgXYQTFOjGMLEO3iGUaV/rGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f3J0qvn+rvvVwChm4elbaqMneARNNlGZFcXc7ze3gk9pJYBibKYot1MqvPiNsABoz
	 4ccwF6Yo1gfvUFE8it2ghyXSZh/3QXHFj2JHf4NSzlKH2gnpx1cPDZFzTmfBNfLstg
	 GaZv82zRmJSDTKsNx0lpkmNsju9BCda6QuQuG8ljbqmfx0qvZhMdSNMnrNYcUUUmME
	 UR+qewiOvM8X0IWNDki0Th07l5ywRW5YoL0HaIPsBqbbVuvQjB6rSttDgYNWXczpcc
	 XLUJkG4CEvzYqqjeCU2WuN0StXCEmXTMgcpQx+3elpTBnoltv5EQTVXEoKOZeLuwS3
	 XbRAQhR4g5HNQ==
Message-ID: <sashiko-outbox-287160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI: acpiphp: Handle PCI _ADR values that cover all
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mouse Zhang" <zhangzihao@hieco.com.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261224093611.1563820-1-zhangzihao@hieco.com.cn>
References: <20261224093611.1563820-1-zhangzihao@hieco.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:47:00 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI: acpiphp: Avoid probing function 7 for a wildcar..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224093611.1563=
820-1-zhangzihao@hieco.com.cn
