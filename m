Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913371;
	b=0LRvnkFKna8MA4v9DLHL7fNQVut78V0UL9u+3ypHyjP6cwb0zROQzAPLEwNKUOqXMsQ+
	 /ONL89hodjMlk3ALp9a13uFZy3PXKtAcW5PCv24GDDchF1DFDOBH35u+lCxV3h1elyKVK
	 jGCLjx3d96Q4gNDu5UPiZuY6CuzU1ORsyFPPtfks76OnoiS0TcO3j7w1e1K0a2UCa2Xgd
	 e8fIYP6OQlKsff7UlzJLil7EmukX4XWB2RPdvsYCW42zYz//e5v1r72ZrFI4CgiF+nFCR
	 I0BEMrHjrMHMZBlcSTbrOBqCspA1R2rfjhM11HCMN7RCN/5ByeTnkFVHX7kp7fGv9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913371;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ceXx0YCQVY8t2BAj7oHXcS/ZyQbv1Lj3Z3sKAg8HRaY=;
	b=x7W3ynqgfHDusALOSV/2Sn3UbXdhAmc5DBbYhY6W+8nofTOmwuPh6CPUtjVFKVAXgdt8
	 dAFIT985vwnABdQ7stqz8nWDv21/Zn7vIRoi5HiHE20NbO3vdo/RLfsqb3yPfTWn1mtx7
	 CGtj987wtV71b2IzHQgi/4FYl+T7Jf7aq8KdrzWcamkxsjkO+2/sdFC+BlJwr4tepmYru
	 m3GqP4kaNIwAtd2QAT/5vf6Cz/WYRdoH4Il/uUjh5nPQXxEJQutZlEealpzaGp65oAoTV
	 B/KxGQ0EGaXvM/As6RbmaMccs+tDP4fy0x0itBbvSIIJEkIKIdP9kF18jjmid5Y68AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbyy2hFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418C2606A6A5;
	Tue, 22 Dec 2026 04:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbyy2hFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6D71F000D9;
	Tue, 22 Dec 2026 04:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913370;
	bh=ceXx0YCQVY8t2BAj7oHXcS/ZyQbv1Lj3Z3sKAg8HRaY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Kbyy2hFGEIru/QRLEwBL07MvJfiqtL9tTGw+R6VhdAogxIVbO4MKq/7vslyYWUx8f
	 fUOlxQLkfa8Sp9bHAbMUnryLsDAOCMgBavp9n1z4I2+vykP23S504g3uPqvktXmgyF
	 RDwzZ8zGIZAARBkN3FwOeqsEgcTFaVIhKN4uQq0CQY3hjTJzqfBl1S+Esl6CtEa+hX
	 i/jlZaQrs2L1PevjGjekIuZsJuQXouRyVcEw9qXMyFfUfSEpcfqmBhGnR/HLjQk4C7
	 ugCkM40tDTZ0k8rpuLKYKZ1ScoGM1xH/+YMw95lRFiNvVFHPcT0KpokIJi2qoi+bho
	 suSwGZjHqZIJw==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 05/27] PCI: liveupdate: Add helpers to preserve
 struct pci_saved_state
From: Pasha Tatashin <tatashin@kernel.org>
To: Vipin Sharma <vipinsh@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, kvm@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 ajayachandra@nvidia.com, alex@shazbot.org, amastro@fb.com, 
 ankita@nvidia.com, apopple@nvidia.com, bhelgaas@google.com, 
 chrisl@kernel.org, christian.koenig@amd.com, corbet@lwn.net, 
 dmatlack@google.com, graf@amazon.com, jacob.pan@linux.microsoft.com, 
 jgg@nvidia.com, jgg@ziepe.ca, jrhilke@google.com, julianr@linux.ibm.com, 
 kees@kernel.org, kevin.tian@intel.com, leon@kernel.org, leonro@nvidia.com, 
 lukas@wunner.de, mattev@meta.com, michal.winiarski@intel.com, 
 parav@nvidia.com, pasha.tatashin@soleen.com, praan@google.com, 
 pratyush@kernel.org, rananta@google.com, rdunlap@infradead.org, 
 rientjes@google.com, rodrigo.vivi@intel.com, rppt@kernel.org, 
 saeedm@nvidia.com, schnelle@linux.ibm.com, skhan@linuxfoundation.org, 
 skhawaja@google.com, vivek.kasireddy@intel.com, witu@nvidia.com, 
 yanjun.zhu@linux.dev, yi.l.liu@intel.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261102153656.1431701-6-vipinsh@google.com>
References: <20261102153656.1431701-1-vipinsh@google.com>
 <20261102153656.1431701-6-vipinsh@google.com>
Date: Mon, 21 Dec 2026 23:22:25 -0500
Message-Id: <179791334516.2593083.5574882475778515933.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=898; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=SiYT8QmZ+i978JTD4HQcbr6xBncLjobpFdnK+luWl5g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfsJzHkMh9vFLptb9M3Kwgv4Dr6+HKqYYCgW8
 roBFRqHtsuJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayn7CQAKCRC7dyhM23N6
 3gugD/49XJSF7nj0+XAnrwFM2don9exi/WCiFvSc3/CpZnEGwRgfOeeu332/ZqWFDrzjaDolPKA
 WRUy9niv3Trqx3SDYh57pI5czdVSDVCGTPQ6htjj8e2J2gP7qkRjL7Uz+2y2Fqoblrwbv49g8W/
 LtACcrfxFMDjrilz5MNwkcyQHV5s2RE09BbqYxcoRbE7GnJ0S736iu+zxhDrZQIrunhajrUgfX/
 TmGq6OH0/4cCUqbAHCfBIDnUzaHTPEiVcKlbPalDUc3MHdXdakxxzhdyLjipYyrD60Jil3x7Qxw
 V1agkaM732Lp2UnGDyu49UN7mghO2deTXxer8HbDbh0xbIIe2Xj/U5MLAVnRoMCOFjpPSQE97Ix
 ToPiMdi7KD4sCWGMmy15utAn9iF1gGqt3nIxlGZ+6QFFYPmNbbekC+I9s6Ws/GPcpG770dDBFtK
 j3vVafVBPWGR4UJgMWN40IB0C14ATFhfYVzLclQqRvJS0eeK2fgkOmHt144UqUSDwIsQefgh8Cn
 fD8SSxYGVj4x6ylZ7ut+MxSuwqen6XMR2HFejPItV1T6og0S2Rf7D/aeGR/Ya2rBcH8Q7nZvSNN
 4bt9Nx55GSN8ciUbmvrG6cWI9s2TVPpKV5pSb84aPAPIojXJu+MrmhkH/8W3vUz5aa3aHPKrj44
 F/OLXfTDbyITXaQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 02 Nov 2026 07:36:34 -0800, Vipin Sharma <vipinsh@google.com> wrote:
> Drivers that keep a device running across Live Update need to hand the
> state they captured with pci_store_saved_state() to the next kernel,
> since the next kernel never sees the device in that state. VFIO, for
> example, captures it at first open and uses it to restore the device
> when the last user closes it.
> 
> struct pci_saved_state is private to the PCI core and its in-memory
> layout is not a stable ABI. Add helpers to serialize it into a
> caller-provided buffer and rebuild it in the next kernel with a stable
> struct pci_saved_state_ser ABI. Using caller-provided buffers allows
> drivers to embed the serialized saved state directly in their own
> KHO-preserved data with a single allocation and lifetime.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

